@story=DMS-112
@smoke
@system_workflow=approvalgroup
Feature: Workflow for Create new Approval group

  @testcaseid=TC-1394 @bug=DMSblah
  Scenario: Verify information on Create new Approval group screen
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User fills the group name,organization name,LEI's,org type
      | group name     | organization name                             | LEI's                                         | org type |
      | test_auto_august_2nd | ALEKHYA PROPERTY DEVELOPMENTS PRIVATE LIMITED | ALEKHYA PROPERTY DEVELOPMENTS PRIVATE LIMITED | PB       |

@TC-1333
  Scenario: User is able to create new approval group
    Given User is on create new approval group screen
    When User fills the group name,organization name,LEI's,org type
      | group name     | organization name    | LEI's                   | org type |
      | test_auto_august_2nd | JPMORGAN CHASE & CO. | JPMorgan Evergreen Fund | PB       |
    Then clicks on next
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
    |users|
    |shashank.singhvi@ihsmarkit.com|
    And  User will submit the changes after adding users to the approval group



