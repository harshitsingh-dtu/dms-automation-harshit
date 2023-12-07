@DMS-1 @DMS-12 @DMS-278
@smoke
  @usermanagement
Feature: User Management validation workflows for listing screen

  @TC-1364
  Scenario: Verify User landing page
    Given User has logged in
    When User clicks on Menu bar on Dashboard
    And User clicks on User management
    Then User reaches the User Managemnet screen

  @TC-1365
  Scenario: User is able to see all fields on listing screen
    Given User is on the User onboarding screen
    Then User can see all the filters
    And User can see the column names
    And User can search for the existing user
    And User can search for new user
    And User can see the edit button
    And User can see the status button
    And User will be able to see the pagination

  @TC-1366 @TC-1367 @TC-1375
  Scenario: Verify search functionality and validate the details
    Given User is on the User onboarding screen
    When User will search for the User
      |User|
      |test user1|
    Then corresponding information of user will be visible on the screen


  @TC-1368
  Scenario: Verify pagination
    Given User is on the User onboarding screen
    Then User can see showing page
    And User can see Records per page
    And User can see Current read count
    And when the user is on the first page then prev button should be disabled
    And when the user is on the last page then next button should be disabled

  @TC-1369
  Scenario: Verify the toggle button on the User management screen
    Given User is on the User onboarding screen
    When User will search for the User
      |User|
      |test user1|
    Then User should be able to able the status of toggle button

    @TC-1351
    Scenario: Verify add new user functionality on user management screen
      Given User is on the User onboarding screen
      When user will search in find and add user and click on Add
      |user|
      |@osttra.com|
