@Global_MRs @document_type=DN
@ApprovalGroupAndMatrix
Feature: Validate one time data exists or not

Scenario: User creates an Empty Approval Group - Dataset for TC-2683
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User generates unique the group name,organization name,LEI's,org type
      | group name              | organisation name                     |doc type  | LEI's   | org type |
      | Automation_MR_AG_Empty_ | OSTTRA INDIA SERVICES PRIVATE LIMITED | DN       |OSTTRA INDIA SERVICES PRIVATE LIMITED | PB       |
    And User clicks on Next button
    And user is redirected to second screen for new approval screen
    And User clicks on Cancel button
    And User validates for the Approval group name
      |group name             |
      |Automation_MR_AG_Empty_|


  Scenario: User creates an Approval Group and adds it to approval matrix - Dataset for TC-2683
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User generates unique the group name,organization name,LEI's,org type
      | group name                  | organisation name                         |doc type  | LEI's   | org type |
      | Automation_MR_AG_with_User_ | 	OSTTRA INDIA SERVICES PRIVATE LIMITED   | DN       |OSTTRA INDIA SERVICES PRIVATE LIMITED | PB       |
    And User clicks on Next button
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
      |user|
      |surbhi.singh2@osttra.com|
    And  User will submit the changes after adding users to the approval group
    And  Validates User added successfully notification and lands on approval group page
    Then user navigates to approval matrix screen
    When user searches for a approval matrix and validates the results
      |approval matrix                       |LEI name                              |org type filter|doc type filter|
      |OSTTRA INDIA SERVICES PRIVATE LIMITED |OSTTRA INDIA SERVICES PRIVATE LIMITED |PB             |DN             |
    And user clicks on the update button
    Then User will search for the approval group to be removed from approval matrix and remove it
      | Document Action     | approval groups  |
      | New Document        | Automation_MR_AG_with_User_|
    And user will submit
    And user validates the approval matrix screen

  Scenario: User adds an approval Group to approval matrix - Dataset for DF
    Given user is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
      |approval matrix                       |LEI name                              |org type filter|doc type filter|
      |OSTTRA INDIA SERVICES PRIVATE LIMITED |OSTTRA INDIA SERVICES PRIVATE LIMITED |PB             |DN             |
    And user clicks on the update button
    Then user will select document action and approval groups
      | Document Action    | approval groups                 |
      | New Document       | Automation_OT_ApprovalGroup_DN_Osttra|
    And user will submit
    And user will click on submit button on Approval matrix Confirmation screen
    And user validates the approval matrix screen

  Scenario: User adds an approval Group to approval matrix - Dataset for CreateAndCancel_DF
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User generates unique the group name,organization name,LEI's,org type
      | group name              | organisation name |doc type  | LEI's   | org type |
      | Automation_MR_EB_       | OSTTRA            | DN       |OSTTRA INDIA SERVICES PRIVATE LIMITED | EB       |
    And User clicks on Next button
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
      |user|
      |surbhi.singh2@osttra.com|
    And  User will submit the changes after adding users to the approval group
    And  Validates User added successfully notification and lands on approval group page
    Then user navigates to approval matrix screen
    When user searches for a approval matrix and validates the results
      |approval matrix |LEI name  |org type filter|doc type filter|
      |OSTTRA INDIA SERVICES PRIVATE LIMITED |OSTTRA INDIA SERVICES PRIVATE LIMITED |EB             |DN             |
    And user clicks on the update button
    Then User will search for the approval group to be removed from approval matrix and remove it
      | Document Action     | approval groups  |
      | New Document        | Automation_MR_EB_|
    And user will submit
    And user validates the approval matrix screen