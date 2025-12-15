Feature: Update Trello Board

  Scenario: Update board name

    * url trello.baseUrl
    * path 'boards', boardId

    * param key = trello.key
    * param token = trello.token
    * param name = 'Updated Board Name'

    When method put
    Then status 200

    And match response.name == 'Updated Board Name'
