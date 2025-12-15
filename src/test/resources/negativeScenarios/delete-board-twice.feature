Feature: Delete board twice

  Scenario: Delete same board twice

    * def create = call read('classpath:trello/create-board.feature')
    * def boardId = create.response.id

  # First delete – OK
    * call read('classpath:trello/delete-board.feature') { boardId: '#(boardId)' }

  # Second delete – should fail
    * url trello.baseUrl
    * path 'boards', boardId

    * param key = trello.key
    * param token = trello.token

    When method delete
    Then status 404
