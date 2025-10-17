@ApprovalGroupAndApprovalMatrix @Regression
@ApprovalGroup @ApprovalGroupCreateWorkflow
Feature: Workflow for Create new Approval group

  @TC-2681
  Scenario: Verify information on Create new Approval group screen
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User generates unique the group name,organization name,LEI's,org type
      | group name | organisation name   | doc type | LEI's          | org type |
      | Automation_AG_empty_test_ | OSTTRA INDIA SERVICES PRIVATE LIMITED      | DN    | OSTTRA | PB       |
    Then clicks on next
    And User validates approval group created successfully notification


  @TC-1333 @TC-1395 @TC=1389 @TC=6105 @Sanity
  Scenario: User is able to create new approval group for 4-way and add user to it
    Given User is on create new approval group screen
    When User generates unique the group name,organization name,LEI's,org type
      | group name | organisation name   | doc type | LEI's          | org type |
      |Automation_AG_with_User_| OSTTRA INDIA SERVICES PRIVATE LIMITED       | 4 Way    | OSTTRA | PB       |
    Then clicks on next
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
      |user|
      |hsbc.test1@testsso.osttra.com|
    And  User will submit the changes after adding users to the approval group
    And  Validates User added successfully notification and lands on approval group page
    Then User validates for the Approval group name
      |group name|
      |Automation_AG_with_User_|
    Then User clicks on update button
    Then User should be redirected to another screen
    Then User deletes the added user in the Approval Group
    Then User will click on Submit Button
    And Validates User removed successfully notification and lands on approval group page



