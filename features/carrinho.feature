#language: pt

Funcionalidade: Carrinho de compras no SauceDemo

  Contexto:
    Dado que estou logado no saucedemo como "standard_user"

  @carrinho @smoke
  Cenario: Adicionar produto ao carrinho
    Quando adiciono o produto "Sauce Labs Backpack" ao carrinho
    Entao o carrinho exibe 1 item

  @carrinho
  Cenario: Adicionar varios produtos ao carrinho
    Quando adiciono o produto "Sauce Labs Backpack" ao carrinho
    E adiciono o produto "Sauce Labs Bike Light" ao carrinho
    E adiciono o produto "Sauce Labs Bolt T-Shirt" ao carrinho
    Entao o carrinho exibe 3 itens

  @carrinho
  Cenario: Remover produto do carrinho na pagina de produtos
    Quando adiciono o produto "Sauce Labs Backpack" ao carrinho
    E removo o produto "Sauce Labs Backpack" na pagina de produtos
    Entao o carrinho nao exibe itens

  @carrinho
  Cenario: Visualizar produtos adicionados no carrinho
    Quando adiciono o produto "Sauce Labs Backpack" ao carrinho
    E adiciono o produto "Sauce Labs Onesie" ao carrinho
    E acesso o carrinho
    Entao a pagina do carrinho e exibida
    E o carrinho contem os produtos:
      | Sauce Labs Backpack |
      | Sauce Labs Onesie   |

  @carrinho
  Cenario: Remover produto na pagina do carrinho
    Quando adiciono o produto "Sauce Labs Backpack" ao carrinho
    E adiciono o produto "Sauce Labs Onesie" ao carrinho
    E acesso o carrinho
    E removo o produto "Sauce Labs Backpack" na pagina do carrinho
    Entao o carrinho contem os produtos:
      | Sauce Labs Onesie |
    E o carrinho exibe 1 item

  @carrinho
  Cenario: Continuar comprando a partir do carrinho
    Quando adiciono o produto "Sauce Labs Backpack" ao carrinho
    E acesso o carrinho
    E clico em continuar comprando
    Entao a pagina de produtos e exibida com sucesso
    E o carrinho exibe 1 item
