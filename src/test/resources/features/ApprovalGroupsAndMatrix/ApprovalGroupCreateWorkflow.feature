@dmsphase1
@story=DMS-112
@smoke
@system_workflow=approvalgroup
Feature: Workflow for Create new Approval group

  @testcaseid=TC-1394 @bug=DMSblah
  Scenario: Verify information on Create new Approval group screen
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User fills the group name,organization name,doc type,LEI's,org type
      | group name | organisation name   | doc type | LEI's          | org type |
      | 25thjan_test_auto  | CITIGROUP INC.      | 4 Way    | CITIGROUP INC. | PB       |

  @TC-1333
  Scenario: User is able to create new approval group
    Given User is on create new approval group screen
    When User fills the group name,organization name,doc type,LEI's,org type
      | group name | organisation name   | doc type | LEI's          | org type |
      | 25_jan_test_auto  | CITIGROUP INC.      | 4 Way    | CITIGROUP INC. | PB       |
    Then clicks on next
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
      |users|
      |surbhi.gupta3@ihsmarkit.com|
    And  User will submit the changes after adding users to the approval group