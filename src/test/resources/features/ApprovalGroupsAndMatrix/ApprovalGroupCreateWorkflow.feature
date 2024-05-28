@document_type=4-way
@story=DMS-112
@smoke
<<<<<<< HEAD
@system_workflow=approvalgroup
Feature: Workflow for Create new Approval group

  @testcaseid=TC-1394 @bug=DMSblah
=======
@approvalgroup
Feature: Workflow for Create new Approval group

  @TC-1394
>>>>>>> 697b4f656ed197f20b1bf1ba65b65d94f677579b
  Scenario: Verify information on Create new Approval group screen
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User fills the group name,organization name,doc type,LEI's,org type
      | group name | organisation name   | doc type | LEI's          | org type |
      | Approval_group_auto_test_ | CITIGROUP INC.      | 4 Way    | CITIGROUP INC. | PB       |

  @TC-1333
  Scenario: User is able to create new approval group
    Given User is on create new approval group screen
    When User fills the group name,organization name,doc type,LEI's,org type
      | group name | organisation name   | doc type | LEI's          | org type |
<<<<<<< HEAD
      |Approval_group_auto_test_| osttra      | 4 Way    | osttra | PB       |
=======
      |Approval_group_auto_test_| citigroup inc.      | 4 Way    | CITIGROUP INC. | PB       |
>>>>>>> 697b4f656ed197f20b1bf1ba65b65d94f677579b
    Then clicks on next
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
      |user|
<<<<<<< HEAD
      |haim.levy@osttra.com|
=======
      |pawan.kumar9@ihsmarkit.com|
>>>>>>> 697b4f656ed197f20b1bf1ba65b65d94f677579b
    And  User will submit the changes after adding users to the approval group