Feature: Delete Trello Board

  Scenario: Delete board

    * url trello.baseUrl
    * path 'boards', boardId

    * param key = trello.key
    * param token = trello.token

    When method delete
    Then status 200
