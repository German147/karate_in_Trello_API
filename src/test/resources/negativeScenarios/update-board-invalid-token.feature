Feature: Update board with invalid token

  Scenario: Update board using invalid credentials

    * def create = call read('classpath:features/boards/create-board.feature')
    * def boardId = create.response.id

    * url trello.baseUrl
    * path 'boards', boardId

    * param key = trello.key
    * param token = 'INVALID_TOKEN'
    * param name = 'Hacked Board'

    When method put
    Then status 401
