@ApprovalGroupAmendments4Way @Regression @US=DMGS-7552
@ApprovalMatrix  @ApprovalGroup

Feature: Workflow for Approval Groups and Approval Matrix Amendments in 4 Way

  @TC-1333 @TC-1395 @TC=1389 @TC=6105 @Sanity
  Scenario: User is able to create new approval group for 4-way and add user to it
    Given User is on create new approval group screen
    When User generates unique the group name,organization name,LEI's,org type
      | group name | organisation name   | doc type | LEI's          | org type |
      |Automation_AG_with_User_| OSTTRA INDIA SERVICES PRIVATE LIMITED       | 4 Way    | OSTTRA | PB       |
    Then clicks on next
    And user is redirected to update approval group screen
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

  @TC=03 @TC=04 @TC=05 @TC=06 @TC=07 @TC=10
  Scenario: Validate deletion of an approval group if it is linked to an approval matrix for 4 Way
    Given User is on create new approval group screen
    And User generates unique the group name,organization name,LEI's,org type
      | group name                                 | organisation name                     | doc type | LEI's                                 | org type |
      | Automation_Approval_Group_Testing_AGT1_010 | OSTTRA INDIA SERVICES PRIVATE LIMITED | 4 Way    | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB       |
    Then user will click next button
    And user is redirected to update approval group screen
    And User will search for the users to be added and add them
      | user                          |
      | hsbc.test1@testsso.osttra.com |
    And  User will submit the changes after adding users to the approval group
    Then User is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
      | approval matrix                       | LEI name                              | org type filter | doc type filter |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB              | 4 Way           |
    Then user clicks on the update button
    Then user will select document action and approval groups
      | Document Action | approval groups                            | Approval Sequence |
      | New Document    | Automation_Approval_Group_Testing_AGT1_010 | 1                 |
    And User will click on Submit Button
    And user will click on Submit button of confirmation pop-up
    Then User will navigate to approval group listing screen
    When User searches for Approval group name in the search bar
      | group name                                 |
      | Automation_Approval_Group_Testing_AGT1_010 |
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
      | OSTTRA INDIA SERVICES PRIVATE LIMITED | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB              | 4 Way           |
    Then user clicks on the update button
    Then User will search for the approval group to be removed from approval matrix and remove it
      | Document Action | Approval Sequence |
      | New Document    | 1                 |
    And User will click on Submit Button
    And user will click on Submit button of confirmation pop-up
    Then User will navigate to approval group listing screen
    When User searches for Approval group name in the search bar
      | group name                                 |
      | Automation_Approval_Group_Testing_AGT1_010 |
    Then User clicks on Delete button for approval group
    Then User clicks on Yes button
    Then User is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
      | approval matrix                       | LEI name                              | org type filter | doc type filter |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB              | 4 Way           |
    Then user clicks on the update button
    Then Add a deleted approval group in approval matrix to check whether it is still present
      | Document Action | approval groups                            | Approval Sequence |
      | New Document    | Automation_Approval_Group_Testing_AGT1_010 | 1                 |

  @CreatingApprovalGroup
  Scenario: Creating approval group for further operations
    Given User is on create new approval group screen
    And User generates unique the group name,organization name,LEI's,org type
      | group name                                 | organisation name                     | doc type | LEI's                                 | org type |
      | Automation_Approval_Group_Testing_AGT1_011 | OSTTRA INDIA SERVICES PRIVATE LIMITED | 4 Way    | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB       |
    Then user will click next button
    And user is redirected to update approval group screen
    And User will search for the users to be added and add them
      | user                          |
      | hsbc.test1@testsso.osttra.com |
    And User will submit the changes after adding users to the approval group
    And User click on create new approval group button
    And User generates unique the group name,organization name,LEI's,org type
      | group name                                 | organisation name                     | doc type | LEI's                                 | org type |
      | Automation_Approval_Group_Testing_AGT1_012 | OSTTRA INDIA SERVICES PRIVATE LIMITED | 4 Way    | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB       |
    Then user will click next button
    And user is redirected to update approval group screen
    And User will search for the users to be added and add them
      | user                          |
      | hsbc.test1@testsso.osttra.com |
    And User will submit the changes after adding users to the approval group
    Then User is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
      | approval matrix                       | LEI name                              | org type filter | doc type filter |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB              | 4 Way           |
    Then user clicks on the update button
    Then user will select document action and approval groups
      | Document Action | approval groups                            | Approval Sequence |
      | New Document    | Automation_Approval_Group_Testing_AGT1_011 | 1                 |
    Then user will select document action and approval groups
      | Document Action | approval groups                            | Approval Sequence |
      | New Document    | Automation_Approval_Group_Testing_AGT1_012 | 2                 |
    And User will click on Submit Button
    And user will click on Submit button of confirmation pop-up

  @TC=11 @TC=12
  Scenario: Check approval group deletion over different 4 Way doc status
    Given User will go to Document screen
    Then User will click on Create new document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    And User select the LEIs
      | Prime Broker 1 | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | Client 1       | 1355 STORM PARKWAY LLC                |
      | Prime Broker 2 | Vladisart Oy                          |
      | Client 2       | CITIGROUP INC.                        |
    Then User clicks on Next button
    Then User click on Approval Workflow in 4 Way
    Then User will use drag and drop PB1 to approval Seq 1 in 4W Document
    Then User clicks on Next button
    And User will select Enforcement rule for new document for amendment and for termination
      | For new document | For amendment |
      | Immediate        | Immediate     |
    Then User clicks on Next button
    Then User clicks on Cancel button
    Then User will navigate to approval group listing screen
    When User searches for Approval group name in the search bar
      | group name                                 |
      | Automation_Approval_Group_Testing_AGT1_011 |
    Then User clicks on Delete button for approval group
    Then Click on Yes button of popup
    Then User validate error message upon failed deletion of approval group
    Then User is on document listing screen again
    And user will select Column Values on Document listing screen
      | Column Name                | value                                 |
      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
      | PB-2 Legal Entity Name     | Vladisart Oy                          |
      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
    Then User clicks on edit icon
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Cash           | Future  |
    And Click on + Add currencies
    And User selects and validates currencies are present in pop-up
      | AED |
    And click on the submit button on pop up screen
    * User will input Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    Then User clicks on Add Auth Line
    Then User clicks on Next button
    And User will input Calculation Type
      | Calculation Type |
      | DSL              |
    And User will input Limit Value
      | Limit Value     |
      | 999999999999999 |
    And User will input Netting Type
      | Netting Type |
      | Greater L/S  |
    Then User enter Bullion Trades in Limit Scope
      | Exclude Metals |
    Then User will input Delta
      | Delta |
      | Yes   |
    Then User will input Product family
      | Product Family |
      | Exotic Options |
    Then User will input Exclude CLS from calculation
      | Exclude CLS |
      | Yes         |
    Then User clicks on Add Limit button
    Then User clicks on Next button
    Then User clicks on Preview & Submit tab
    And User clicks on submit for approval button
    Then User will navigate to approval group listing screen
    When User searches for Approval group name in the search bar
      | group name                                 |
      | Automation_Approval_Group_Testing_AGT1_011 |
    Then User clicks on Delete button for approval group
    Then Click on Yes button of popup
    Then User validate error message upon failed deletion of approval group
    When User searches for Approval group name in the search bar
      | group name                                 |
      | Automation_Approval_Group_Testing_AGT1_012 |
    Then User clicks on Delete button for approval group
    Then Click on Yes button of popup
    Then User validate error message upon failed deletion of approval group

  @TC=13 @TC=14 @TC=15
  Scenario: Check approval group deletion over In-approval status for doc for second approver
    Given User will go to Document screen
    And user will select Column Values on Document listing screen
      | Column Name                | value                                 |
      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | EB-1 Legal Entity Name     | Koudenburg B.V.                       |
      | Client-1 Legal Entity Name | CITIGROUP INC.                        |
      | Document Status            | In-approval                           |
    And Clicks on Approve Button for approval Group
    And Click on Approve button of popup
    Then User will navigate to approval group listing screen
    When User searches for Approval group name in the search bar
      | group name                                 |
      | Automation_Approval_Group_Testing_AGT1_010 |
    Then User clicks on Delete button for approval group
    Then Click on Yes button of popup
    Then User validate error message upon failed deletion of approval group
    Then User is on document listing screen again
    And user will select Column Values on Document listing screen
      | Column Name                | value                                 |
      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | EB-1 Legal Entity Name     | Koudenburg B.V.                       |
      | Client-1 Legal Entity Name | CITIGROUP INC.                        |
      | Document Status            | In-approval                           |
    And Clicks on Approve Button for approval Group
    And Click on Approve button of popup
    Then User will navigate to approval group listing screen
    When User searches for Approval group name in the search bar
      | group name                                 |
      | Automation_Approval_Group_Testing_AGT1_011 |
    Then User clicks on Delete button for approval group
    Then Click on Yes button of popup
    Then User validate error message upon failed deletion of approval group
    Then User waits for 10 seconds
    Then User is on document listing screen again
    And user will select Column Values on Document listing screen
      | Column Name                | value                                 |
      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | EB-1 Legal Entity Name     | Koudenburg B.V.                       |
      | Client-1 Legal Entity Name | CITIGROUP INC.                        |
      | Document Status            | Enforced                              |
    Then User clicks on Terminate button
    Then User will click submit button on the terminate confirmation pop up
    Then User will navigate to approval group listing screen
    When User searches for Approval group name in the search bar
      | group name                                 |
      | Automation_Approval_Group_Testing_AGT1_010 |
    Then User clicks on Delete button for approval group
    Then Click on Yes button of popup
    Then User validate error message upon failed deletion of approval group