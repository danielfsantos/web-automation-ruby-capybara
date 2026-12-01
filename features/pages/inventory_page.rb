class InventoryPage < SitePrism::Page
  element :page_title, '.title'
  element :cart_link, '.shopping_cart_link'
  element :cart_badge, '.shopping_cart_badge'
  elements :inventory_items, '.inventory_item'

  def add_product_to_cart(product_name)
    find_product(product_name).find('button', text: 'Add to cart').click
  end

  def remove_product_from_cart(product_name)
    find_product(product_name).find('button', text: 'Remove').click
  end

  private

  def find_product(product_name)
    inventory_items.find { |el| el.text.include?(product_name) }
  end
end
