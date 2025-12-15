Feature: Create Trello Board

  Scenario: Create a board successfully using Karate config

    * url trello.baseUrl
    * path 'boards'

    * param key = trello.key
    * param token = trello.token
    * param name = 'My Board Using Karate'

    When method post
    Then status 200

    And match response.name == 'My Board Using Karate'
    And match response.id != null
