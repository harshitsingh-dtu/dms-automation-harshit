@DMS-112 @smoke
Feature: Workflow for Approval group update

  Scenario: Verify the update button functionality
    Given User is on Approval group screen
    When User clicks on update button
    Then User should be redirected to another screen

    Scenario: Verify that search bar functionality
      Given User is on Approval group screen
      When User searches for group name in the search bar
      |group name|
      |test_auto12:18:00.861424600|
      Then Corresponding group name in the list will be shown

      Scenario: Verify Add user functionality
        Given User will search for group name and reaches the update screen
          |group name|
          |test_auto12:18:00.861424600|
        Then User will search for the users to be added and add them
        |users|
        |abc  |
        And User will submit the changes after adding users to the approval group