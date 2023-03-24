 @DMS-112
   @smoke
Feature: Workflow for Approval Groups Validation
  Scenario: verify that approval group listing screen is visible
    Given User is on Approval group screen
    Then List of Approval group should be visbile to the user

  Scenario: verify that Create approval group button is visible on this page
    Given User is on Approval group screen
    Then Create Approval button is visible to the user

  Scenario:verify that all the information in approval group table is correct
    Given User is on Approval group screen
    Then User should be able to see  Group name Organisation Name, LEIS Name, Org Type, Number of Users, Created on and Action columns in the table