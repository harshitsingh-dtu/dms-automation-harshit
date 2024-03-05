@approvalgroup
@DMS-112
@smoke
@dmsphase1
Feature: Workflow for Approval group update

  @TC-1389
  Scenario: Verify the update button functionality
    Given User is on Approval group screen
    When User clicks on update button
    Then User should be redirected to another screen

  @TC-1391
  Scenario: Verify Add user functionality
    Given User is on Approval group screen
    And User will search for group name and reaches the update screen
      |group name|
      |Approval_group_auto_test_|
    Then User will search for the users to be added and add them
      |users|
      |shivani.jadon@osttra.com|
    And User will submit the changes after adding users to the approval group

  @TC-1392 @TC-1397
  Scenario: Verify remove user functionality
    Given User is on Approval group screen
    And User will search for group name and reaches the update screen
      |group name|
      |Approval_group_auto_test_|
    Then User will search for the users to be removed and remove them
      |users|
      |shivani.jadon@osttra.com|
    And User will submit the changes after adding users to the approval group