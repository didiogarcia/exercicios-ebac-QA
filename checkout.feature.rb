Feature: Cadastro no checkout
  Como cliente da EBAC-SHOP
  Quero concluir meu cadastro
  Para finalizar minha compra

  Background:
    Dado que estou na página de checkout

  Scenario: Tentativa de cadastro com campos obrigatórios vazios
    Quando tento confirmar o cadastro sem preencher os campos obrigatórios
    Então o sistema deve exibir mensagem de alerta

  Scenario Outline: Cadastro com validação de dados
    Quando preencho todos os campos obrigatórios
    E informo o e-mail "<email>"
    E confirmo o cadastro
    Então o sistema deve exibir "<resultado>"

    Examples:
      | email                 | resultado                                       |
      | cliente@email.com     | Cadastro realizado com sucesso                  |
      | email-invalido        | E-mail em formato inválido                      |
      |                       | Existem campos obrigatórios não preenchidos     |
