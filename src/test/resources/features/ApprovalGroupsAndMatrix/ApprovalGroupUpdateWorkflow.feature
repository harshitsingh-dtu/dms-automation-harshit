@approvalgroup
@DMS-112
@smoke
@document_type=4-way
Feature: Workflow for Approval group update
  @TC-1394
  Scenario: Verify information on Create new Approval group screen
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User fills the group name,organization name,doc type,LEI's,org type
      | group name | organization name   | doc type | LEI's          | org type |
      | Approval_group_auto_test_ | CITIGROUP INC.      | 4 Way    | CITIGROUP INC. | PB       |

  @TC-1333
  Scenario: User is able to create new approval group
    Given User is on create new approval group screen
    When User fills the group name,organization name,doc type,LEI's,org type
      | group name | organization name   | doc type | LEI's          | org type |
      |Approval_group_auto_test_| osttra      | 4 Way    | osttra | PB       |
    Then clicks on next
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
      |user|
      |haim.levy@osttra.com|
    And  User will submit the changes after adding users to the approval group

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
      |user|
      |app_svc_user@osttra.com|
    And User will submit the changes after adding users to the approval group

  @TC-1392 @TC-1397
  Scenario: Verify remove user functionality
    Given User is on Approval group screen
    And User will search for group name and reaches the update screen
      |group name|
      |Approval_group_auto_test_|
    Then User will search for the users to be removed and remove them
      |users|
      |app_svc_user@osttra.com|
    And User will submit the changes after adding users to the approval group