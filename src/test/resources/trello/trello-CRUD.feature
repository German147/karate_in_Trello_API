Feature: Full CRUD lifecycle for Trello Board

  Scenario: Create, read, update, mark as viewed and delete a board

    * def create = call read('create-board.feature')
    * def boardId = create.response.id

    * call read('get-board-by-id.feature') { boardId: '#(boardId)' }
    * call read('update-board.feature') { boardId: '#(boardId)' }
    * call read('delete-board.feature') { boardId: '#(boardId)' }
