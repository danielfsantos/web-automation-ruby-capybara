class CartPage < SitePrism::Page
  element :page_title, '.title'
  element :continue_shopping_button, '#continue-shopping'
  elements :cart_items, '.cart_item'

  def product_names
    cart_items.map { |item| item.find('.inventory_item_name').text }
  end

  def remove_product(product_name)
    item = cart_items.find { |el| el.text.include?(product_name) }
    item.find('button', text: 'Remove').click
  end
end
