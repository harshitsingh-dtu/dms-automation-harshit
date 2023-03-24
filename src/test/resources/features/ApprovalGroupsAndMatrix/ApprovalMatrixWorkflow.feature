@DMS-113 @DMS-386
@smoke
Feature: Validation workflows for Approval matrix listing page
  Scenario: User reaches the approval matrix listing screen
    Given user is on approval matrix listing screen

  Scenario: User can see all the elements on the listing screen
    Given user is on approval matrix listing screen
    Then user will be able to see create approval matrix button
    And user will be able to see search bar
    And user will be able to see organization name, LEIs name, org type, doc type, created on, action
    And user will be able to see update button

  Scenario: validating the search functionality
    Given user is on approval matrix listing screen
    When user seaches for a approval matrix
      |approval matrix|
      |CITIGROUP INC. |
    Then corresponding search is shown on the listing page

  Scenario: create approval matrix button functionality
    Given user is on approval matrix listing screen
    Then check if create approval button is visible
    And when clicked, user redirects to the create screen

  Scenario: update button functionality
    Given user is on approval matrix listing screen
    Then check if update button is visible
    And when clicked, user redirects to the update screen

