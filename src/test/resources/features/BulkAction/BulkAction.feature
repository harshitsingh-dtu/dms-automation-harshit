@BulkAction @Regression

Feature: Bulk Action Approved

Scenario: User is able to approve the documents through Bulk Action
#  Given User is on Document Page
#Given User is on create new approval group screen
#When User generates unique the group name,organization name,LEI's,org type
#| group name | organisation name   | doc type | LEI's          | org type |
#|Automation_BAAG_with_User_| OSTTRA INDIA SERVICES PRIVATE LIMITED       | 4 Way    | THE MOYRA BRUCE FAMILY TRUST | PB       |
#Then clicks on next
#And user is redirected to second screen for new approval screen
#And User will search for the users to be added and add them
#|user|
#|hsbc.test1@testsso.osttra.com|
#And  User will submit the changes after adding users to the approval group
#Then user navigates to approval matrix screen
#Given user is on approval matrix listing screen
#When user searches for a approval matrix and validates the results
#|approval matrix |LEI name  |org type filter|doc type filter|
#|OSTTRA INDIA SERVICES PRIVATE LIMITED           |THE MOYRA BRUCE FAMILY TRUST |PB             |4 Way          |
#Then user clicks on the update button
#And user validates the update approval matrix screen
Then user will select document action and update the approval groups in approval matrix
| Document Action   | approval groups                | Approval Sequence |
| New Document      | Automation_BAAG_with_User_| 1                 |
| Remove Currency   | Automation_BAAG_with_User_| 1                 |
#And user will submit
#And user will click on Submit button of confirmation pop-up
#And user validates the approval matrix screen
Given User is on Document Page
Then User clicks on Create New Document
Then User select document type,acting as
| Document Type | Acting As |
| 4 Way         | PB        |
Then User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
| Prime Broker 1 | Clients 1    | Prime Broker 2 |Clients 2     |
|THE MOYRA BRUCE FAMILY TRUST	|WS Midco B.V.   |TATANKA B.V.  |HB Trading B.V. |
Then User clicks on Next button
Then User validates the document version ID on 4W creation Screen
Then User will Drag participants and arrange them in approval sequence correspondence to their document action
|Participants      |Document_Action           |Approval_sequence|
|Prime Broker - 1  |New Document              |1                |
|Prime Broker - 1  |Remove Currency	          |1                |
Then User clicks on Next button
Then User select rules in Enforcement rule
And User clicks on Auth Scope Tab
Then User Add Asset Class, Product Family, Product to the Auth Scope
| Asset Class | Product Family | Product |
| FX          | Volatility | Volatility Swap |
And User adds Currencies
#    And User enables Tenor
* User will input Auth Tenor value
| Auth Value |
| 3          |
* User will select tenor in Auth Tenor
| Auth Tenor |
| Years      |
And User clicks on Add Auth Line
And User clicks on Next button
And User clicks on Limit Scope
And User will input Calculation Type
|Calculation Type|
|DSL|
And User will input Limit Value
|Limit Value|
|999999999999999|
And User will input Netting Type
|Netting Type|
|Greater L/S |
Then User will input Product family
|Product Family|
| Exotic Options      |
Then User will input Delta
|Delta|
|Yes  |
Then User enter Bullion Trades in Limit Scope
|Exclude Metals|
Then User will input Exclude CLS from calculation
|Exclude CLS|
|Yes        |
Then User clicks on Add Limit button
Then User clicks on Next button
And User clicks on Preview & Submit tab
Then User Final Preview & Submit the Document
Then User clicks on Bulk Action button
And User selects Approve from Bulk Action menu
Then User will select doc type for approval
| Doc Type |
| 4 way   |
Then User will select acting as LEIs for approval
| Acting as      |
|213800NJVZVKN3MWD759 (PB) |
And User will select approval group for approval
| Approval Group |
|Automation_BAAG_with_User_|
Then User clicks on Next button
Then User selects all documents that needs to be approved
And click on Approve button
And Verify user is on the bulk request screen now
And User selects initiator by LEI and clicks on View Details Button
| Approval Group |
|THE MOYRA BRUCE FAMILY TRUST|
Then User validates the document version ID and compares both the ids
And User validates the Batch status
  And User refreshes the browser on Batch Details Screen
And User validates the Processed Batch status
#And User validates Limit Value in Document Preview
#| Limit value            |
#| 14 |
#And user searches for Document ID and validate the latest version


Scenario: User is able to reject the documents through Bulk Action
#Given User is on create new approval group screen
#When User generates unique the group name,organization name,LEI's,org type
#| group name | organisation name   | doc type | LEI's          | org type |
#|Automation_BAAG_with_User_| OSTTRA INDIA SERVICES PRIVATE LIMITED       | 4 Way    | 121 WACKER, LLC | PB       |
#Then clicks on next
#And user is redirected to second screen for new approval screen
#And User will search for the users to be added and add them
#|user|
#|hsbc.test1@testsso.osttra.com|
#And  User will submit the changes after adding users to the approval group
#And user navigates to approval matrix screen
#When user searches for a approval matrix and validates the results
#|approval matrix |LEI name  |org type filter|doc type filter|
#|OSTTRA INDIA SERVICES PRIVATE LIMITED           |121 WACKER, LLC |PB             |4 Way          |
#Then user clicks on the update button
#And user validates the update approval matrix screen
#Then user will select document action and update the approval groups in approval matrix
#| Document Action   | approval groups                | Approval Sequence |
#| New Document      | Automation_BAAG_with_User_| 1                 |
#| Remove Currency   | Automation_BAAG_with_User_| 1                 |
#And user will submit
#And user will click on Submit button of confirmation pop-up
#And user validates the approval matrix screen
Given User is on Document Page
Then User clicks on Create New Document
Then User select document type,acting as
| Document Type | Acting As |
| 4 Way         | PB        |
Then User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
| Prime Broker 1 | Clients 1    | Prime Broker 2 |Clients 2     |
|121 WACKER, LLC	|BNP Paribas Investment Holdings B.V.   |WS Midco B.V.  |HB Trading B.V. |
Then User clicks on Next button
Then User validates the document version ID on 4W creation Screen
Then User will Drag participants and arrange them in approval sequence correspondence to their document action
|Participants      |Document_Action           |Approval_sequence|
|Prime Broker - 1  |New Document              |1                |
|Prime Broker - 1  |Remove Currency	          |1                |
Then User clicks on Next button
Then User select rules in Enforcement rule
And User clicks on Auth Scope Tab
Then User Add Asset Class, Product Family, Product to the Auth Scope
| Asset Class | Product Family | Product |
| FX          | Volatility | Volatility Swap |
And User adds Currencies
* User will input Auth Tenor value
| Auth Value |
| 3          |
* User will select tenor in Auth Tenor
| Auth Tenor |
| Years      |
And User clicks on Add Auth Line
And User clicks on Next button
And User clicks on Limit Scope
And User will input Calculation Type
|Calculation Type|
|DSL|
And User will input Limit Value
|Limit Value|
|999999999999999|
And User will input Netting Type
|Netting Type|
|Greater L/S |
Then User will input Product family
|Product Family|
| Exotic Options      |
Then User will input Delta
|Delta|
|Yes  |
Then User enter Bullion Trades in Limit Scope
|Exclude Metals|
Then User will input Exclude CLS from calculation
|Exclude CLS|
|Yes        |
Then User clicks on Add Limit button
Then User clicks on Next button
And User clicks on Preview & Submit tab
Then User Final Preview & Submit the Document
Then User clicks on Bulk Action button
And User selects Reject from Bulk Action menu
Then User will select doc type for reject
| Doc Type |
| 4 way   |
Then User will select acting as LEIs for reject
| Acting as      |
|549300R8VQU8TQTZVP73 (PB)|
And User will select approval group for reject
| Approval Group |
|Automation_BAAG_with_User_|
Then User clicks on Next button
Then User selects all documents that needs to be rejected
And click on Reject button
And Verify user is on the bulk request screen now
And User selects initiator by LEI and clicks on View Details Button
| Approval Group |
|121 WACKER, LLC|
Then User validates the document version ID and compares both the ids
#And User validates the Batch status
And User refreshes the browser on Batch Details Screen
And User validates the Processed Batch status

# will fail
Scenario: User is able to edit the limit through Bulk Action
Given User is on Document Page
Then User clicks on Bulk Action button
And User selects edit button
And User clicks on editButton for BulkEdit
Then User will select doc type for edit
| Doc Type |
| 4 way   |
Then User will select acting as LEIs for edit
| Acting as      |
|OSTTRA INDIA SERVICES PRIVATE LIMITED|
And User will select action type for edit
| Action type |
| Edit Limit  |
Then User clicks on NextButton
And Verify user is able to see Document ID, Document Version ID, Document Status
And Select document
|Document ID|
|4W-401639-A|
And Verify next button and click
And Verify user able to change edit Limit value
|New Value|
| 14   |
And Verify submit for approval
And Verify user is on the bulk request screen now
And User selects initiator by LEI and clicks on View Details Button
| Approval Group |
|OSTTRA INDIA SERVICES PRIVATE LIMITED|
And User validates the Batch status
And User waits for 20 seconds
And User refreshes the browser on Batch Details Screen for status to be processed
And User validates the Processed Batch status
And User clicks on document version ID on Batch Details Dashboard
And User validates Limit Value in Document Preview
| Limit value            |
| 14 |

  Scenario: User is able to remove products through Bulk Action
    Given User is on Document Page
    Then User clicks on Bulk Action button
    And User selects edit button
    And User clicks on editButton for BulkEdit
    Then User will select doc type for edit
      | Doc Type |
      | 4 way   |
    Then User will select acting as LEIs for edit
      | Acting as      |
      |OSTTRA INDIA SERVICES PRIVATE LIMITED|
    And User will select action type for edit
      | Action type |
      | Remove Product  |
    Then User clicks on NextButton
  And Verify user is able to see Document ID, Document Version ID, Document Status
    And Select document
      |Document ID|
      |4W-401639-A|
    And Verify next button and click
    And Verify select product family
      |product family|
      |cash|
    And Verify product selection
      |product|
      |Future|
    And Verify remove product line button
    And Verify submit for approval
    And Verify user is on the bulk request screen now
    And User selects initiator by LEI and clicks on View Details Button
      | Approval Group |
      |OSTTRA INDIA SERVICES PRIVATE LIMITED|
    And User validates the Batch status
    And User waits for 20 seconds
    And User refreshes the browser on Batch Details Screen for status to be processed
    And User validates the Processed Batch status
    And User clicks on document version ID on Batch Details Dashboard
  And User validates Auth Scope Data in Document Preview of Bulk Action