
Feature: Authentication and authorization of the login screen
  Scenario: verify valid login
    Given user types in the email id
      |email id|
      |testuser2@dummy.dummy|
    And user types in the password and submit
      |password|
      |dummy_pass|
    Then user profile is visible on the screen after successful login

  Scenario:verify invalid login with wrong email
      Given user types in the wrong email id
      |email id|
      |gydmfbsjoh@ear.com|
      And user types in the password and submit
      |password|
      |dummy_pass|
      Then User not found alert should be visible

  Scenario: verify invalid login with wrong password
        Given user types in the email id
          |email id|
          |gydmfbsjoh@bear.com|
        And user types in the wrong password and submit
        |password|
        |dummy_passss|
        Then User not found alert should be visible
@smoke
  Scenario:Verify successful logout
    Given Click on logout button
    Then user is redirected to login screen
    @smoke
  Scenario: Verify the back button security after logout
    Given Click on logout button
    When After successful logout on the login screen press the back button
    Then user should not be able to navigate to any page of application

  @smoke
  Scenario: Verify the back button security after login
    Given User has logged in using the credentials
    When After successful login press the back button
#    Then user should stay on home page
    @smoke
  Scenario: Verify simultaneous login
    Given User has logged in using the credentials
    When user go to new tab and try to login
    Then user is already logged in for the new tab




#
#  @smoke
#Scenario: Verify user is able to login
#  Given urn
#    And login
#    And redirect
#    When  create button c,lick
#    And details
#    Then redirect screen
#    And informatiob