Feature: Get board with invalid id

  Scenario: Get board using non existing id

    * url trello.baseUrl
    * path 'boards', 'invalid-board-id-123'

    * param key = trello.key
    * param token = trello.token

    When method get
    Then status 404
