@Regression @QtestBugs

Feature: To verify the bugs of qtest

  Scenario: Validation of optional tenor
    Given User is on the organization update screen
      | listing screen search lei |
      | Kapor Trust               |
    When User searches for the LEI in the search bar
      | update screen search lei |
      | Kapor Trust              |
    Then User is able to change the status of org type from online to lite
      | Org type |
      | PB       |
    Then User click on submit button
    Then User validates the message
      | Status Updated successfully |
    Then User is on Approval Group Screen
    Given User is on create new approval group screen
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

  @TC-8410
  Scenario: Making the DF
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
    Then User will input Calculation Type
      | Calculation Type |
      | DSL              |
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
    * User will input Exclude CLS from calculation
      | Exclude CLS |
      | No          |
    Then User clicks on Add Limit button
    And User clicks on Save As Draft button
    Then User clicks on Preview & Submit tab
    Then User clicks on submit for approval button

  Scenario: To make the DN
    Given User is on Document Page
    Then User will click on Create new document
    Then User select document type,acting as
      | Document Type | Acting As |
      | DN            | PB        |
    And User select the LEIs
      | Prime Broker 1 | Kapor Trust                           |
      | EB 1           | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | Client 1       | CITIGROUP INC.                        |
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
      | Client-1 Legal Entity Name | CITIGROUP INC.                        |
      | Document Status            | In-approval                           |
    And Clicks on Approve Button for approval Group
    And Click on Approve button of popup
    Then User Verifies The Credit Link Sync Status

    Scenario: Filter check
      Given User is on Document Page
      Then User will click on the Add Edit query button

