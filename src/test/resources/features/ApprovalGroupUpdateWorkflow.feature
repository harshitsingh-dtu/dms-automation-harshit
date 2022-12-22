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

  Scenario: Verify the update button functionality
    Given User is on Approval group screen
    When User clicks on update button
    Then User should be redirected to another screen

    Scenario: Verify that search bar functionality
      Given User is on Approval group screen
      When User searches for group name in the search bar
      Then Corresponding group name in the list will be shown

      Scenario: Verify Add user functionality
        Given User will search for group name and reaches the update screen
        Then User will search for the users to be added and add them
        And User will submit the changes after adding users to the approval group