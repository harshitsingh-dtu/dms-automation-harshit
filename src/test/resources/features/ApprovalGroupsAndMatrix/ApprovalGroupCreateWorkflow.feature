@document_type=4-way
@smoke
@approvalgroup
Feature: Workflow for Create new Approval group

  @TC-2681
  Scenario: Verify information on Create new Approval group screen
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User fills the group name,organization name,doc type,LEI's,org type
      | group name | organisation name   | doc type | LEI's          | org type |
      | Approval_group_auto_test_ | CITIGROUP INC.      | DN    | CITIGROUP INC. | PB       |
    Then clicks on next
    And User validates approval group created successfully notification


  @TC-1333,1395
  Scenario: User is able to create new approval group
    Given User is on create new approval group screen
    When User fills the group name,organization name,doc type,LEI's,org type
      | group name | organisation name   | doc type | LEI's          | org type |
      |Approval_group_auto_test_| citigroup inc.      | 4 Way    | CITIGROUP INC. | PB       |
    Then clicks on next
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
      |user|
      |surbhi.singh2+auto@osttra.com|
    And  User will submit the changes after adding users to the approval group
    And  User validates approval group notification and lands on approval group page