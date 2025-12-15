Feature: Verify Board Properties


  Scenario Outline: Verify board properties
    Given url trello.baseUrl
    And path 'boards', <boardId>
    And param key = trello.key
    And param token = trello.token

    When method get
    Then status 200
    * print response
    And match response.name == <boardName>
    And match response.prefs.permissionLevel == <visibility>
    And match response.prefs.voting == <availability>
    And match response.prefs.background == <colour>
    And match response.prefs.switcherViews[1].viewType == 'Table'

    Examples:
      | boardId    | boardName      | visibility | availability | colour
      | '7a3O2lwR' | 'GermanBoard2' | 'private'  | 'disabled'   | 'blue'
