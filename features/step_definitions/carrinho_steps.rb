inventory_page = InventoryPage.new
cart_page = CartPage.new

Quando(/^adiciono o produto "([^"]*)" ao carrinho$/) do |nome_produto|
  inventory_page.add_product_to_cart(nome_produto)
end

Quando(/^removo o produto "([^"]*)" na pagina de produtos$/) do |nome_produto|
  inventory_page.remove_product_from_cart(nome_produto)
end

Quando(/^acesso o carrinho$/) do
  inventory_page.cart_link.click
end

Quando(/^removo o produto "([^"]*)" na pagina do carrinho$/) do |nome_produto|
  cart_page.remove_product(nome_produto)
end

Quando(/^clico em continuar comprando$/) do
  cart_page.continue_shopping_button.click
end

Então(/^o carrinho exibe (\d+) ite(?:m|ns)$/) do |quantidade|
  expect(inventory_page).to have_cart_badge
  expect(inventory_page.cart_badge.text.to_i).to eq(quantidade.to_i)
end

Então(/^o carrinho nao exibe itens$/) do
  expect(inventory_page).to have_no_cart_badge
end

Então(/^a pagina do carrinho e exibida$/) do
  expect(cart_page).to have_page_title
  expect(cart_page.page_title.text).to eq('Your Cart')
end

Então(/^o carrinho contem os produtos:$/) do |tabela|
  produtos_esperados = tabela.raw.flatten
  expect(cart_page).to have_cart_items(count: produtos_esperados.size)
  expect(cart_page.product_names).to match_array(produtos_esperados)
end
