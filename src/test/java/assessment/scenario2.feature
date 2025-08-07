
Feature: This API returns details of all areas on a floor. The Area ID returned for each area is used as the primary identifier in other API calls.

  Background: 
    * header Accept = 'application/json'
    * def baseurl = 'https://gorest.co.in/'
    * def token = 'fc101757ddacc08a4667fa11f1c3d60373d16ef046687ebee06be18303298590'

Scenario: Verify status for first entry is only either "active" or "inactive"
  Given url baseurl + 'public/v2/users'
  And header Authorization = 'Bearer ' + token
  When method get
  Then status 200
  * print response
  * def firstUserStatus = response[0].status
  * match firstUserStatus == 'active' || firstUserStatus == 'inactive'
