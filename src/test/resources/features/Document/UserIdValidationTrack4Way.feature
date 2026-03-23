#@Regression @US=DMGS-7703 @UserIdValidationInTrack4Way
#
##  Failing due to DMGS-8060
#Feature: To Validate the User Ids present in the track for 4Way
#
#  Scenario: Creation of Approval Groups for the further use
#    Given User is on create new approval group screen
#    And User generates unique the group name,organization name,LEI's,org type
#      | group name       | organisation name                     | doc type | LEI's                                 | org type |
#      | Automation_AG_05 | OSTTRA INDIA SERVICES PRIVATE LIMITED | 4 Way    | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB       |
#    Then user will click next button
#    And user is redirected to second screen for new approval screen
#    And User will search for the users to be added and add them
#      | user                          |
#      | hsbc.test1@testsso.osttra.com |
#    And User will search for the users to be added and add them
#      | user                       |
#      | sarthak.agrawal@osttra.com |
#    And  User will submit the changes after adding users to the approval group
#    Then User click on create new approval group button
#    And User generates unique the group name,organization name,LEI's,org type
#      | group name       | organisation name                     | doc type | LEI's                                 | org type |
#      | Automation_AG_04 | OSTTRA INDIA SERVICES PRIVATE LIMITED | 4 Way    | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB       |
#    Then user will click next button
#    And user is redirected to second screen for new approval screen
#    And User will search for the users to be added and add them
#      | user                          |
#      | hsbc.test1@testsso.osttra.com |
#    And  User will submit the changes after adding users to the approval group
#    Then User is on approval matrix listing screen
#    When user searches for a approval matrix and validates the results
#      | approval matrix                       | LEI name                              | org type filter | doc type filter |
#      | OSTTRA INDIA SERVICES PRIVATE LIMITED | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB              | 4 Way           |
#    Then user clicks on the update button
#    Then user will select document action and approval groups
#      | Document Action | approval groups  | Approval Sequence |
#      | New Document    | Automation_AG_03 | 1                 |
#    Then user will select document action and approval groups
#      | Document Action | approval groups  | Approval Sequence |
#      | New Document    | Automation_AG_04 | 2                 |
#    And user will submit
#    And user will click on Submit button of confirmation pop-up
#
#  @TC-07
#  Scenario: To Validate No approval workflow message
#    Given User will go to Document screen
#    Then User will click on Create new document
#    Then User select document type,acting as
#      | Document Type | Acting As |
#      | 4 Way         | PB        |
#    And User select the LEIs
#      | Prime Broker 1 | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client 1       | 1355 STORM PARKWAY LLC                |
#      | Prime Broker 2 | Vladisart Oy                          |
#      | Client 2       | CITIGROUP INC.                        |
#    Then User clicks on Next button
#    Then User clicks on Cancel button
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#    Then User will click on Track button
#    Then User validates text is visible
#      | No Approval workflow was defined for this document action. |
#    Then User clicks on close button
#
#  Scenario: To create a 4 way document for further operation
#    Given User will go to Document screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#    Then User clicks on edit icon
#    Then User click on Approval Workflow in 4 Way
#    Then User will use drag and drop PB1 to approval Seq 1 in 4W Document
#    Then User clicks on Next button
#    And User will select Enforcement rule for new document for amendment and for termination
#      | For new document | For amendment |
#      | Immediate        | Immediate     |
#    Then User clicks on Next button
#    Then User clicks on Auth Scope Tab
#    Then User Add Asset Class, Product Family, Product to the Auth Scope
#      | Asset Class | Product Family | Product |
#      | FX          | Cash           | Future  |
#    And Click on + Add currencies
#    And User selects and validates currencies are present in pop-up
#      | AED |
#    And click on the submit button on pop up screen
#    * User will input Auth Tenor value
#      | Auth Value |
#      | 3          |
#    * User will select tenor in Auth Tenor
#      | Auth Tenor |
#      | Years      |
#    Then User clicks on Add Auth Line
#    Then User clicks on Next button
#    And User will input Calculation Type
#      | Calculation Type |
#      | DSL              |
#    And User will input Limit Value
#      | Limit Value     |
#      | 999999999999999 |
#    And User will input Netting Type
#      | Netting Type |
#      | Greater L/S  |
#    Then User enter Bullion Trades in Limit Scope
#      | Exclude Metals |
#    Then User will input Delta
#      | Delta |
#      | Yes   |
#    Then User will input Product family
#      | Product Family |
#      | Exotic Options |
#    Then User will input Exclude CLS from calculation
#      | Exclude CLS |
#      | Yes         |
#    Then User clicks on Add Limit button
#    Then User clicks on Next button
#    Then User clicks on Preview & Submit tab
#    And User clicks on submit for approval button
#
#  @TC-01 @TC-03 @TC-04 @TC-06 @TC-09 @TC-12 @TC-15
#  Scenario: To Validate the userIds on DN
#    Given User will go to Document screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#    And Clicks on Approve Button for approval Group
#    And User will select approval group for approval
#      | Approval Group   |
#      | Automation_AG_05 |
#    And Click on Approve button of popup
#    And Clicks on Approve Button for approval Group
#    And User will select approval group for approval
#      | Approval Group   |
#      | Automation_AG_06 |
#    And Click on Approve button of popup
#    Then User refreshes the document screen
#    And user will select Column Values on Document listing screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | Enforced                              |
#    Then User will click on Track button
#    Then Validate the initiator lei in the track
#      | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#    Then User clicks on Expand Icon for approval groups
#    Then User verify approved tick mark for the 1st approval group
#    Then User validates the user id of the designated approval group
#      | GroupName        | UserID                        |
#      | Automation_AG_05 | hsbc.test1@testsso.osttra.com |
#    Then User verify approved tick mark for the 2nd approval group
#    Then User validates the user id of the designated approval group
#      | GroupName        | UserID                        |
#      | Automation_AG_06 | hsbc.test1@testsso.osttra.com |
#    Then User validates approved document status in track graph
#    Then User clicks on close button
#
#  @TC-17 @TC-19
#  Scenario: To check the compare functionality of the document
#    Given User will go to Document screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | Enforced                              |
#    Then User clicks on edit icon
#    And User will select action type for edit
#      | Action type |
#      | Edit Limit  |
#    Then User will click on submit
#    Then User clicks on Cancel button for edit limit screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | Draft                                 |
#    Then User clicks on compare button icon
#    Then User will compare the version of the document
#      | Approved version | Current version |
#      | 001              | 002             |
#    Then User closes the compare screen
#    Then User refreshes the document screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | Enforced                              |
#    Then User clicks on edit icon
#    And User will select action type for edit
#      | Action type |
#      | Edit Limit  |
#    Then User will click on submit
#    And User will input Limit Value on Edit Limit screen
#      | Limit Value |
#      | 1323231     |
#    Then User clicks on submit for approval button for Edit Limit
#    And User validates the message
#      | Limit scope updated successfully |
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | Draft                                 |
#    Then User clicks on compare button icon
#    Then User will compare the version of the document
#      | Approved version | Current version |
#      | 001              | 002             |
#    Then User closes the compare screen
#
#  @TC-18
#  Scenario: To check the compare functionality of the document with the new version
#    Given User will go to Document screen
#    And user will select Column Values on Document listing screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | Draft                                 |
#    Then User clicks on edit icon
#    And User will input Limit Value on Edit Limit screen
#      | Limit Value |
#      | 13232311    |
#    Then User clicks on submit for approval button for Edit Limit
#    Then User clicks on No button
#    Then User refreshes the document screen
#    And user will select Column Values on Document listing screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | Enforced                              |
#    Then User clicks on edit icon
#    And User will select action type for edit
#      | Action type |
#      | Edit Limit  |
#    Then User will click on submit
#    Then User clicks on Cancel button for edit limit screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | Draft                                 |
#    Then User clicks on compare button icon
#    Then User will compare the version of the document
#      | Approved version | Current version |
#      | 002              | 004             |
#    Then User closes the compare screen
#    Then User click on delete button
#    Then User refreshes the document screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | Enforced                              |
#    Then User clicks on Terminate button
#    Then User will click submit button on the terminate confirmation pop up
#    Then User validates the message
#      | Document is terminated |
#
#  Scenario: To create a document to validate the reject document case
#    Given User will go to Document screen
#    Then User will click on Create new document
#    Then User select document type,acting as
#      | Document Type | Acting As |
#      | 4 Way         | PB        |
#    And User select the LEIs
#      | Prime Broker 1 | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client 1       | 1355 STORM PARKWAY LLC                |
#      | Prime Broker 2 | Vladisart Oy                          |
#      | Client 2       | CITIGROUP INC.                        |
#    Then User clicks on Next button
#    Then User click on Approval Workflow in 4 Way
#    Then User will use drag and drop PB1 to approval Seq 1 in 4W Document
#    Then User clicks on Next button
#    And User will select Enforcement rule for new document for amendment and for termination
#      | For new document | For amendment |
#      | Immediate        | Immediate     |
#    Then User clicks on Next button
#    Then User clicks on Auth Scope Tab
#    Then User Add Asset Class, Product Family, Product to the Auth Scope
#      | Asset Class | Product Family | Product |
#      | FX          | Cash           | Future  |
#    And Click on + Add currencies
#    And User selects and validates currencies are present in pop-up
#      | AED |
#    And click on the submit button on pop up screen
#    * User will input Auth Tenor value
#      | Auth Value |
#      | 3          |
#    * User will select tenor in Auth Tenor
#      | Auth Tenor |
#      | Years      |
#    Then User clicks on Add Auth Line
#    Then User clicks on Next button
#    And User will input Calculation Type
#      | Calculation Type |
#      | DSL              |
#    And User will input Limit Value
#      | Limit Value     |
#      | 999999999999999 |
#    And User will input Netting Type
#      | Netting Type |
#      | Greater L/S  |
#    Then User enter Bullion Trades in Limit Scope
#      | Exclude Metals |
#    Then User will input Delta
#      | Delta |
#      | Yes   |
#    Then User will input Product family
#      | Product Family |
#      | Exotic Options |
#    Then User will input Exclude CLS from calculation
#      | Exclude CLS |
#      | Yes         |
#    Then User clicks on Add Limit button
#    Then User clicks on Next button
#    Then User clicks on Preview & Submit tab
#    And User clicks on submit for approval button
#
#  @TC-05 @TC-13
#  Scenario: To validate the userId for reject document case
#    Given User will go to Document screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | EB-1 Legal Entity Name     | Koudenburg B.V.                       |
#      | Client-1 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | In-approval                           |
#    And Clicks on Approve Button for approval Group
#    And User will select approval group for approval
#      | Approval Group   |
#      | Automation_AG_05 |
#    And Click on Approve button of popup
#    And User will click on reject icon
#    And User will select approval group for approval
#      | Approval Group   |
#      | Automation_AG_06 |
#    Then User click on Reject Button on popup
#    Then User refreshes the document screen
#    And user will select Column Values on Document listing screen
#      | Column Name                | value                                 |
#      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Client-1 Legal Entity Name | 1355 STORM PARKWAY LLC                |
#      | PB-2 Legal Entity Name     | Vladisart Oy                          |
#      | Client-2 Legal Entity Name | CITIGROUP INC.                        |
#      | Document Status            | Rejected                              |
#    Then User will click on Track button
#    Then User clicks on Expand Icon for approval groups
#    Then User verify approved tick mark for the 1st approval group
#    Then User verify rejected tick mark for the approval group
#    Then User validates the user id of the designated approval group
#      | GroupName        | UserID                        |
#      | Automation_AG_06 | hsbc.test1@testsso.osttra.com |
#    Then User validates rejected document status in track graph
#    Then User clicks on close button
#
#  @ResettingTheData
#  Scenario: Resetting the data
#    Given User is on approval matrix listing screen
#    When user searches for a approval matrix and validates the results
#      | approval matrix                       | LEI name                              | org type filter | doc type filter |
#      | OSTTRA INDIA SERVICES PRIVATE LIMITED | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB              | 4 Way           |
#    Then user clicks on the update button
#    Then User will search for the approval group to be removed from approval matrix and remove it
#      | Document Action | Approval Sequence |
#      | New Document    | 1                 |
#    Then User will search for the approval group to be removed from approval matrix and remove it
#      | Document Action | Approval Sequence |
#      | New Document    | 1                 |
#    And user will submit
#    And user will click on Submit button of confirmation pop-up
#    Then User will navigate to approval group listing screen
#    When User searches for Approval group name in the search bar
#      | group name       |
#      | Automation_AG_05 |
#    Then User clicks on Delete button for approval group
#    Then User clicks on Yes button
#    When User searches for Approval group name in the search bar
#      | group name       |
#      | Automation_AG_06 |
#    Then User clicks on Delete button for approval group
#    Then User clicks on Yes button
