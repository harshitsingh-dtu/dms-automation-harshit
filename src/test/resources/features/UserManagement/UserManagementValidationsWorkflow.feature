@DMS-1 @DMS-12 @DMS-278
@smoke
Feature: User Management validation workflows for listing screen

  Scenario: User is able to see all fields on listing screen
    Given User is on the User onboarding screen
    Then User can see all the filters
    And User can see the column names
    And User can search for the existing user
    And User can search for new user
    And User can see the edit button
    And User can see the status button
