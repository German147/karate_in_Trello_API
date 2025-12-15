Feature: Get board with invalid token

  Scenario: Unauthorized access using invalid token

    * url trello.baseUrl
    * path 'boards', 'me'

    * param key = trello.key
    * param token = 'INVALID_TOKEN'

    When method get
    Then status 401
