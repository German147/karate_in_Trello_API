Feature: Get Trello Board by using shortLink

  Scenario: Get board by shortLink

    * def shortLink = '7a3O2lwR'
    * def TrelloUtils = Java.type('com.barreragermanAPI.TrelloUtils')

    * url trello.baseUrl
    * path 'boards', shortLink

    * param key = trello.key
    * param token = trello.token

    When method get
    Then status 200

    * print response
    * def extractedId = TrelloUtils.extractShortIdFromUrl(response.shortUrl)
    * print shortLink
    And match extractedId == shortLink
    And match response.name == "GermanBoard2"
    And match response.prefs.permissionLevel == 'private'




