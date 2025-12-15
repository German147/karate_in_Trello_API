Feature: Verify Trello boards by id

  Scenario Outline: Verify board exists and is private

    * def shortLink = <boardId>
    * def TrelloUtils = Java.type('com.barreragermanAPI.TrelloUtils')

    Given url trello.baseUrl
    And path 'boards', shortLink
    And param key = trello.key
    And param token = trello.token

    When method get
    Then status 200

    * def extractedId = TrelloUtils.extractShortIdFromUrl(response.shortUrl)

    And match extractedId == shortLink
    And match response.prefs.permissionLevel == 'private'

    Examples:
      | boardId    |
      | '7a3O2lwR' |
      | '4LznlHiT' |
      | 'NB8vxpRM' |
      | 'se9IH8oC' |
      | '07Ix2XTy' |
