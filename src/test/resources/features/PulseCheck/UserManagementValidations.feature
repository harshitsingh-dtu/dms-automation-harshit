@usermanagement
@document_type=4-way @PulseCheck
Feature: User Management validation workflows for listing screen

  @TC-1364
  Scenario: Verify User landing page
    Given User has logged in
    When User clicks on User management
    Then User reaches the User Management screen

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

  @TC-1368
  Scenario: Verify pagination
    Given User is on the User onboarding screen
    Then User can see showing page
    And User can see Records per page
    And User can see Current read count
    And when the user is on the first page then prev button should be disabled
    And when the user is on the last page then next button should be disabled


