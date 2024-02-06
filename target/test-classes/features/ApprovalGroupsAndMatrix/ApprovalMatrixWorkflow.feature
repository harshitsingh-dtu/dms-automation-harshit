@DMS-113 @DMS-386
@smoke @approvalmatrix
@dmsphase1
Feature: Validation workflows for Approval matrix listing page

  @TC-*
  Scenario: User reaches the approval matrix listing screen
    Given user is on approval matrix listing screen


  @TC-1398 @TC-1399,*
  Scenario: User can see all the elements on the listing screen
    Given user is on approval matrix listing screen
    Then user will be able to see create approval matrix button
    And user will be able to see search bar
    And user will be able to see organization name, LEIs name, org type, doc type, created on, action
    And user will be able to see update button

  @TC-1407*
  Scenario: validating the search functionality
    Given user is on approval matrix listing screen
    When user seaches for a approval matrix
      |approval matrix     |
      |ANAND BHAWAN|
    Then corresponding search is shown on the listing page

  @TC-New*
  Scenario: create approval matrix button functionality
    Given user is on approval matrix listing screen
    Then check if create approval button is visible
    And when clicked, user redirects to the create screen

  @TC-1418*
  Scenario: update button functionality
    Given user is on approval matrix listing screen
    Then check if update button is visible
    And when clicked, user redirects to the update screen

  @TC-1408*
  Scenario: Verify pagination
    Given user is on approval matrix listing screen
    Then User can see showing page
    And User can see Records per page
    And User can see Current read count
    And when the user is on the first page then prev button should be disabled
    And when the user is on the last page then next button should be disabled