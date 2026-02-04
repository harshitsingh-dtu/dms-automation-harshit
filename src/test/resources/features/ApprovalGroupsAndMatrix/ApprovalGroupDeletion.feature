@ApprovalGroupAmendments @Regression @DMGS-7552

Feature: Workflow for Approval Groups and Approval Matrix Amendments

  @TC=01
  Scenario: To observe the status column of the approval group
    Given User is on Approval group screen
    Then the "Deleted" column should only contain "True" or "False" for the first 10 rows


  @TC=03 @TC=04 @TC=05 @TC=06 @TC=07
  Scenario: Validate deletion of an approval group if it is linked to an approval matrix
    Given User is on create new approval group screen
    And User generates unique the group name,organization name,LEI's,org type
      | group name                                 | organisation name                     | doc type | LEI's                                 | org type |
      | Automation_Approval_Group_Testing_AGT1_001 | OSTTRA INDIA SERVICES PRIVATE LIMITED | DN       | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB       |
    Then user will click next button
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
      | user                          |
      | hsbc.test1@testsso.osttra.com |
    And  User will submit the changes after adding users to the approval group
    Then User is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
      | approval matrix                       | LEI name                              | org type filter | doc type filter |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB              | DN              |
    Then user clicks on the update button
    Then user will select document action and approval groups
      | Document Action | approval groups                            | Approval Sequence |
      | New Document    | Automation_Approval_Group_Testing_AGT1_001 | 1                 |
    And user will submit
    And user will click on Submit button of confirmation pop-up
    Then User will navigate to approval group listing screen
    When User searches for Approval group name in the search bar
      | group name                                 |
      | Automation_Approval_Group_Testing_AGT1_001 |
    Then User clicks on Delete button for approval group
    Then User validates the delete message on the popup
    Then User clicks on the No button on popup
    Then User redirects to approval group screen with no action performed
    Then User clicks on Delete button for approval group
    Then Click on Yes button of popup
    Then User validate error message upon failed deletion of approval group
    Then User is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
      | approval matrix                       | LEI name                              | org type filter | doc type filter |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB              | DN              |
    Then user clicks on the update button
    Then User will search for the approval group to be removed from approval matrix and remove it
      | Document Action | Approval Sequence |
      | New Document    | 1                 |
    And user will submit
    And user will click on Submit button of confirmation pop-up
    Then User will navigate to approval group listing screen
    When User searches for Approval group name in the search bar
      | group name                                 |
      | Automation_Approval_Group_Testing_AGT1_001 |
    Then User clicks on Delete button for approval group
    Then User clicks on Yes button





