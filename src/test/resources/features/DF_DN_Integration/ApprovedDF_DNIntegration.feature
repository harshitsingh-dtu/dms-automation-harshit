@DF_DNIntegration @ApprovedDF_DNIntegration

Feature: Create an approved DF and it's corresponding EDNs

  @FirstTestcase
  Scenario: Create an Approved DF
    Given User resets DF document
      | docTypeId | 7e8116e9-0bb6-4317-bc1b-f980b97bd794 |
      | pbLeiId   | 254900SLCV8KI86BHL86                 |
      | ebLeiId   | 529900PQNOEZ0U8A2W75                 |
    Given User is on Document Framework Page
    And Click on create New Document Framework button
    Then User select acting as
    | Acting As |
    | PB        |
    And User select the LEIs
    | Prime Broker 1 | OSTTRA INDIA SERVICES PRIVATE LIMITED |
    | EB 1           | Rolf Küstner e.K.                     |
    Then User clicks on Next button
    Then User clicks on Next button
    And User validates the approval Wokflow for DN
    Then User will Drag participants and arrange them in approval sequence correspondence to their document action
      | Participants     | Document_Action        | Approval_sequence |
      | Prime Broker - 1 | New Document           | 1                 |
    Then User clicks on enforcement rules tab for DF
    And User validates the enforcement screen
    And User will select Enforcement rule for new document for amendment and for termination
    | For new document | For amendment |
    | Immediate        | Immediate     |
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
    | Asset Class | Product Family | Product |
    | FX          | Cash           | Future  |
    And Click on + Add currencies
    And User selects and validates currencies are deliverable in pop-up
    | JPY |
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
    Then User validates the toast message
      |Document is Approved|

   @SecondTestcase
  Scenario: User creates an Approved EDN
    Given User is on the all document screen
    Then User resets DN document
      | docTypeId   | 2bf00cd5-9056-41a1-a44d-5eb7a555010d |
      | pbLeiId     | 254900SLCV8KI86BHL86                 |
      | ebLeiId     | 529900PQNOEZ0U8A2W75                 |
      | clientLeiId | 529900PQNOEZ0U8A2W75                 |
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | DN            | PB        |
    And User select the LEIs
      |Prime Broker 1   | OSTTRA INDIA SERVICES PRIVATE LIMITED    |
      |EB 1             | Rolf Küstner e.K.                        |
      |Client 1         | Rolf Küstner e.K.                        |
    Then User clicks on Next button
    Then User validates the toast message
      | Document Created |
    Then User clicks on Auth Scope Tab
    Then User deletes all the auth Lines if available
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Cash           | Future  |
    And User clicks on Add Auth Line
    Then User enables all Auth Lines
    Then User clicks on Next button
    Then User enable the Limit line and validate the same
    Then User clicks on Save As Draft button
    Then User validates the message
      |Limit scope updated successfully|
    Then User Final Preview & Submit the Document
    Then Users click on Commit button on the following functionality is not supported pop-up
    Then User validates the Document approved message
      |Document is In-approval|
    And user will select Column Values on Document listing screen
      |Column Name                   |value                                 |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |EB-1 Legal Entity Name        |Rolf Küstner e.K.                     |
      |Document status               |In-approval                           |
    And User approves the document
    And User validates the toast message
      |Document is Approved|

  @ThirdTestcase
  Scenario: User creates an In-approval EDN
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                                 |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |EB-1 Legal Entity Name        |Rolf Küstner e.K.                     |
      |Document Status               |Enforced                              |
    Then User validates the Copy icon and clicks on it
    Then User select acting as
      | Acting As |
      | PB        |
    And User select the LEIs
      |Client 1         |3G Fund, L.P.          |
    Then User clicks on Next button
    And User validates the toast message
      |Document copied successfully|
    Then User Final Preview & Submit the Document
    Then Users click on Commit button on the following functionality is not supported pop-up
    Then User validates the Document approved message
      |Document is In-approval|

  @FourthTestcase
  Scenario: User Edits an Approved DF and validates the new version of EDN is created
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name         |value                                 |
      |PB Name             |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |EB Name             |Rolf Küstner e.K.                     |
      |Lifecycle status    |Approved                              |
    Then User clicks on edit icon
    And User will select acting as LEIs for edit
      | Acting as            |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED |
    And User will select action type for edit
      | Action type |
      | Edit Document Framework |
    And User will click on Submit Button
    Then User clicks on Auth Scope Tab
    Then User deletes all the auth Lines
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Volatility     | Volatility Swap |
    And Click on + Add currencies
    And User will search for the currency and select them
      |currency list|
      |AED|
      |CLF|
      |COP|
      |CRC|
      |ISK|
    And click on the submit button on pop up screen
    And User enables Tenor
    * User will input Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    Then User clicks on Add Auth Line
    And User clicks on Limit Scope
    Then User deletes the limit Lines in DF
    Then User will input Calculation Type
      | Calculation Type |
      | NOP              |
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
    Then User clicks on the Impacted Auth Scope Docs button
    Then User clicks on Expand button in Scope Change Preview Tab
    Then User enabled Lines in impacted documents
    Then User clicks on confirm button
    And User validates the message
      |Data saved successfully.|
    Then User clicks on the Impacted Limit Scope Docs button
    Then User clicks on Expand button in Scope Change Preview Tab
    Then User enabled Lines in impacted documents
    And User will input Limit Value in impacted documents
      | Limit Value |
      | 9999999999  |
    And User clicks on confirm button
    And User validates the message
      |Data saved successfully.|
    And User clicks on submit for approval button
    And User validates the message
      |Document is Approved|

  
#    Then User clicks on All documents in side menu
#    Then user searches for Document ID and validate the latest version

#  Scenario: User validates the changes in new version of EDNs by clicking on compare button
