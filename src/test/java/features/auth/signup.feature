Feature: Signup

  Background:
    * url baseUrl
    * path 'signup'
    * def newUser = 'user_' + java.lang.System.currentTimeMillis()
    * def password = 'mypassword'

  @smoke @createUser
  Scenario: Crear un nuevo usuario
    Given request { username: '#(newUser)', password: '#(password)' }
    When method post
    Then status 200
    And match header content-type contains 'application/json'
    And match response == '#notnull'

  @regression
  Scenario: Intentar crear un usuario ya existente
    Given request { username: 'existing_user', password: '#(password)' }
    When method post
    Then status 200
    And match header content-type contains 'application/json'
    And match response == { errorMessage: 'This user already exist.' }


