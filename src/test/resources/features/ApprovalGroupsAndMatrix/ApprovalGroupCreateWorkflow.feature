@DMS-112
@smoke
Feature: Workflow for Create new Approval group
  Scenario: User is able to create new approval group
    Given User is on create new approval group screen
    When User fills the group name,organization name,LEI's,org type
      |group name| organization name| LEI's| org type|
      |test_auto |JPMORGAN CHASE & CO.|JPMORGAN CHASE & CO.|PB|
    Then clicks on next
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
    |users|
    |shashank.singhvi@ihsmarkit.com|
    And  User will submit the changes after adding users to the approval group
