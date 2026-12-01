require 'capybara'
require 'capybara/cucumber'
require 'capybara/rspec'
require 'selenium-webdriver'
require 'capybara/selenium/driver'
require 'site_prism'

RSpec.configure do |config|
	config.include Capybara::DSL, :type => :request
  end

Capybara.register_driver :selenium do |app|
	options = Selenium::WebDriver::Options.chrome
	if ENV['HEADLESS']
    # Configuração para GitHub Actions / Servidores CI (Linux sem GUI)
    options.add_argument('--headless=new')
    options.add_argument('--no-sandbox')
    options.add_argument('--disable-dev-shm-usage')
    options.add_argument('--disable-gpu')
    options.add_argument('--window-size=1920,1080')
  else
    # Configuração para desenvolvimento local
    options.add_argument('--start-maximized')
  end

  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end

Capybara.default_driver = :selenium
Capybara.default_max_wait_time = 15

# Capybara 3.40 limpa o estado do Chrome com Storage.clearDataForOrigin(origin: '*'),
# que o Chrome 158+ rejeita. Nesse caso, limpa cookies e storage da origem atual.
module ChromeResetCompat
  def reset!
    return super unless @browser

    origin = begin
      uri = URI.parse(current_url)
      "#{uri.scheme}://#{uri.host}#{":#{uri.port}" unless uri.port == uri.default_port}" if uri.is_a?(URI::HTTP)
    rescue StandardError
      nil
    end

    begin
      super
    rescue Selenium::WebDriver::Error::InvalidArgumentError
      execute_cdp('Network.clearBrowserCookies')
      execute_cdp('Storage.clearDataForOrigin', origin: origin, storageTypes: 'cookies,local_storage') if origin
    end
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeResetCompat)
