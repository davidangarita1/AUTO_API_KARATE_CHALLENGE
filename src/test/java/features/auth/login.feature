Feature: Login

  Background:
    * url baseUrl
    * path 'login'
    * def signupData = callonce read('classpath:features/auth/signup.feature@createUser')
    * def user = signupData.newUser
    * def password = signupData.password

  Scenario: Usuario y password correcto en login
    Given request { username: '#(user)', password: '#(password)'}
    When method post
    Then status 200
    And match response contains '#string'
    And match response contains 'Auth_token'
    And match header content-type contains 'application/json'

  Scenario: Usuario y password incorrecto en login
    Given request { username: '#(user)', password: 'password123'}
    When method post
    Then status 200
    And match response == { errorMessage: 'Wrong password.'}
    And match header content-type contains 'application/json'
