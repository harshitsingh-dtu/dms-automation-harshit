@Regression @QtestBugs

Feature: To verify the bugs of qtest

  @TC-6700
  Scenario: Making the Org Online and also creating data
    Given User is on the organization update screen
      | listing screen search lei |
      | Kapor Trust               |
    Then User makes the lei Online for PB
    Then User click on submit button
    Then User validates the message
      | Status Updated successfully |
    Then User is on create new approval group screen
    And User generates unique the group name,organization name,LEI's,org type
      | group name                                 | organisation name                     | doc type | LEI's                                 | org type |
      | Automation_Approval_Group_Testing_AGT1_001 | OSTTRA INDIA SERVICES PRIVATE LIMITED | DN       | OSTTRA INDIA SERVICES PRIVATE LIMITED | EB       |
    Then user will click next button
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
      | user                          |
      | hsbc.test1@testsso.osttra.com |
    And  User will submit the changes after adding users to the approval group
    Then User is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
      | approval matrix                       | LEI name                              | org type filter | doc type filter |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED | OSTTRA INDIA SERVICES PRIVATE LIMITED | EB              | DN              |
    Then user clicks on the update button
    Then user will select document action and approval groups
      | Document Action | approval groups                            | Approval Sequence |
      | New Document    | Automation_Approval_Group_Testing_AGT1_001 | 1                 |
    And user will submit
    And user will click on Submit button of confirmation pop-up

  @TC-8410 @TC-6687 @TC-6690
  Scenario: Validate optional tenor scenario and check exclude cls disabled with NOP
    Given User is on Document Framework Page
    And Click on create New Document Framework button
    Then User select acting as
      | Acting As |
      | EB        |
    And User select the LEIs
      | Prime Broker 1 | Kapor Trust                           |
      | EB 1           | OSTTRA INDIA SERVICES PRIVATE LIMITED |
    Then User clicks on Next button
    Then User click on Approval Workflow for DN tab
    Then User will use drag and drop Initiator to approval Seq 1 in DF
    Then User clicks on Next button
    Then User clicks on enforcement rules tab for DF
    And User will select Enforcement rule for new document for amendment and for termination
      | For new document | For amendment |
      | Immediate        | Immediate     |
    And User clicks on Save As Draft button
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Cash           | Spot    |
    And Click on + Add currencies
    And User will search for the currency and select them
      | currency list |
      | AED           |
    And click on the submit button on pop up screen
    And User clicks on Add Auth Line
    Then User clicks on Save As Draft button
    Then User validates the message
      | Auth scope saved successfully |
    Then User deletes all the auth Lines
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Cash           | Future  |
    And Click on + Add currencies
    And User will search for the currency and select them
      | currency list |
      | AED           |
    And click on the submit button on pop up screen
    And User enables Tenor
    * User will input Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    Then User clicks on Add Auth Line
    Then User clicks on Next button
    Then User will input Calculation Type
      | Calculation Type |
      | NOP              |
    Then User validates Exclude CLS is enable or not
    * User will input Netting Type
      | Netting Type        |
      | Gross excluding USD |
    And User enter Bullion Trades in Limit Scope
      | Include Metals |
    Then User will input Delta
      | Delta |
      | No    |
    Then User will input Product family
      | Product Family |
      | Cash           |
    Then User clicks on Add Limit button
    And User clicks on Save As Draft button
    Then User clicks on Preview & Submit tab
    Then User clicks on submit for approval button

  @TC-6672 @TC-6685 @TC-6695 @TC-6704 @TC-8347
  Scenario: Validate the approval workflow of an Initiator and validating CL Sync
    Given User is on Document Page
    Then User will click on Create new document
    Then User select document type,acting as
      | Document Type | Acting As |
      | DN            | EB        |
    And User select the LEIs
      | Prime Broker 1 | Kapor Trust                           |
      | EB 1           | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | Client 1       | Koudenburg B.V.                       |
    Then User clicks on Next button
    Then User clicks on Document terms tab
    And User will click on the CK editor and type text into document content
      | Content                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vitae, eleifend ac, enim. Aliquam lorem ante, dapibus in, viverra quis, feugiat a, tellus. Phasellus viverra nulla ut metus varius laoreet. Quisque rutrum. Aenean imperdiet. Etiam ultricies nisi vel augue. Curabitur ullamcorper ultricies nisi. Nam eget dui. Etiam rhoncus. Maecenas tempus, tellus eget condimentum rhoncus, sem quam semper libero, sit amet adipiscing sem neque sed ipsum. Nam quam nunc, blandit vel, luctus pulvinar, hendrerit id, lorem. Maecenas nec odio et ante tincidunt tempus. Donec vitae sapien ut libero venenatis faucibus. Nullam quis ante. Etiam sit amet orci eget eros faucibus tincidunt. Duis leo. Sed fringilla mauris sit amet nibh. Donec sodales sagittis magna. |
    Then User clicks on Next button
    Then User validates the message
      | Document terms updated successfully |
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Cash           | Future  |
    And User clicks on Add Auth Line
    And User enables all Auth Lines
    And User clicks on Next button
    Then User enable the Limit line and validate the same
    Then User clicks on limit line edit icon and enters value
      | 123456789 |
    Then User clicks on Next button
    Then User validates the message
      | Limit scope updated successfully |
    And User clicks on Preview & Submit tab
    And User clicks on submit for approval button
    And Click on Commit button of popup
    And user will select Column Values on Document listing screen
      | Column Name                | value                                 |
      | PB-1 Legal Entity Name     | Kapor Trust                           |
      | EB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | Client-1 Legal Entity Name | Koudenburg B.V.                       |
      | Document Status            | In-approval                           |
    And Clicks on Approve Button for approval Group
    And Click on Approve button of popup

  @TC-6704 @TC-6674
  Scenario: Validating the filter is working for the updated value
    Given User is on Document Page
    Then User will click on the Add Edit query button
    And User clicks on Add query block
    And User performs multiple Add query block
      | field                      | operator | value                                 | condition |
      | PB-1 Legal Entity Name     | =        | Kapor Trust                           | AND       |
      | EB-1 Legal Entity Name     | =        | OSTTRA INDIA SERVICES PRIVATE LIMITED | AND       |
      | Client-1 Legal Entity Name | =        | Koudenburg B.V.                       | AND       |
      | Document Status            | =        | Enforced                              | null      |
    Then User clicks on Apply
    And User waits for 3 seconds
    And User clicks on document version ID on Dashboard
    And User validates Auth Scope Data in view as PDF
      | Product        | Currencies | Tenor   |
      | FX Cash Future | AED        | 3 Years |
    Then User clicks on close button
    Then User Verifies The Credit Link Sync Status
    Then User clicks on edit icon
    And User will select acting as LEIs for edit
      | Acting as                             |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED |
    And User will select action type for edit
      | Action type |
      | Edit Limit  |
    Then User click on submit button
    Then User enter on notification recipient email ID
      | hsbc.test1@testsso.osttra.com |
    Then User validates the message
      | Document Participant Data Updated |
    Then User enter a limit value
      | Limit Value |
      | 999999999   |
    Then User clicks on submit for approval button on edit screen
    Then User will click on the Add Edit query button
    And User clicks on Add query block
    And User performs multiple Add query block
      | field                      | operator | value                                 | condition |
      | PB-1 Legal Entity Name     | =        | Kapor Trust                           | AND       |
      | EB-1 Legal Entity Name     | =        | OSTTRA INDIA SERVICES PRIVATE LIMITED | AND       |
      | Client-1 Legal Entity Name | =        | Koudenburg B.V.                       | AND       |
      | Document Status            | =        | Enforced                              | null      |
    Then User clicks on Apply
    And User waits for 3 seconds
    And User clicks on document version ID on Dashboard
    Then User validates the limit value in the limit line in Pdf
      | limit value   |
      | $ 999,999,999 |
    Then User clicks on close button
    Then User clicks on Terminate button
    Then User click on submit button
    Then User validates the message
      | Document is terminated |

  @ResettingData
  Scenario: Reset the data
    Then User is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
      | approval matrix                       | LEI name                              | org type filter | doc type filter |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED | OSTTRA INDIA SERVICES PRIVATE LIMITED | EB              | DN              |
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
    Then User validates the message
      | Approval group deleted successfully. |
    Then User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      | Column Name      | value                                 |
      | PB Name          | Kapor Trust                           |
      | EB Name          | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | Lifecycle status | Approved                              |
    Then User clicks on Terminate button
    Then Click on Yes button of popup
    Then User validates the message
      | Document is terminated |
    Then User is on the organization update screen
      | listing screen search lei |
      | Kapor Trust               |
    Then User makes the lei Lite for PB
    Then User clicks on Yes button
    Then User click on submit button
    Then User validates the message
      | Status Updated successfully |
