Feature: Authentication and authorization of the login screen
  Scenario: verify valid login
    Given user types in the email id
      |email id|
      |abheek.babel@ihsmarkit.com|
    And user types in the password and submit
      |password|
      |Dummy@123456|
    Then user profile is visible on the screen after successful login

  Scenario:verify invalid login with wrong email
    Given user types in the wrong email id
      |email id|
      |gydmfbsjoh@ear.wcom|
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
  @smoke @dmsphase1
  Scenario:Verify successful logout
    Given Click on logout button
    Then user is redirected to login screen
  @smoke @dmsphase1
  Scenario: Verify the back button security after logout
    Given Click on logout button
    When After successful logout on the login screen press the back button
    Then user should not be able to navigate to any page of application

  @smoke @dmsphase1
  Scenario: Verify the back button security after login
    Given User has logged in using the credentials
    When After successful login press the back button
#    Then user should stay on home page
  @smoke @dmsphase1
  Scenario: Verify simultaneous login
    Given User has logged in using the credentials
    When user go to new tab and try to login
    Then user is already logged in for the new tab
  @smoke
  Scenario: Verify forgot password functionality
    Given User is on the login screen
    When User clicks on the forgot password button
    Then Verify if user is able to enter email id and get a notification on screen
      |email id|
      |app_svc_user@osttra.com|
  @smoke
  Scenario: Verify login with enter key
    Given user types in the email id
      |email id|
      |app_svc_user@osttra.com|
    And User types in the password
      |password|
      |dummy_pass|
    Then Verify if user is able to login after pressing enter key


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