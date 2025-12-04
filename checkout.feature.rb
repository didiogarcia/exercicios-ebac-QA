Funcionalidade: Cadastro no checkout
  Como cliente da EBAC-SHOP
  Quero concluir meu cadastro
  Para finalizar minha compra

  Contexto:
    Dado que estou na página de checkout

  Cenário: Tentativa de cadastro com campos obrigatórios vazios
    Quando tento confirmar o cadastro sem preencher os campos obrigatórios
    Então o sistema deve exibir uma mensagem de alerta

  Esquema do Cenário: Cadastro com validação de dados
    Quando preencho todos os campos obrigatórios e informo o e-mail "<email>"
    Então o sistema deve exibir "<resultado>"

    Exemplos:
      | email                 | resultado                                       |
      | cliente@email.com     | Cadastro realizado com sucesso                  |
      | email-invalido        | E-mail em formato inválido                      |
      |                       | Existem campos obrigatórios não preenchidos     |


