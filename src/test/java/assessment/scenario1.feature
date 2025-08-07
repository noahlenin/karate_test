Feature: This API returns details of all areas on a floor. The Area ID returned for each area is used as the primary identifier in other API calls.

  Background: 
    * header Accept = 'application/json'
    * def baseurl = 'https://gorest.co.in/'
    * def token = 'fc101757ddacc08a4667fa11f1c3d60373d16ef046687ebee06be18303298590'
    * def uniqueId = java.util.UUID.randomUUID().toString()
    * def name = 'Archan_' + uniqueId
    * def email = 'archan_' + uniqueId + '@example.com'

  Scenario: create a user and verify the id is number format
    Given url baseurl + 'public/v2/users'
    And header Authorization = 'Bearer ' + token
    And header Content-Type = 'application/json'
    And request
      """
      {
        "name": "#(name)",
        "email": "#(email)",
        "gender": "male",
        "status": "active"
      }
      """
    When method post
    Then status 201
    * print response
    * match response.id == '#number'
