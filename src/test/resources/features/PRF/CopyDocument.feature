@PRF @document_type=4-way
@CopyDocument
Feature: Copying an enforced document and validating the copied data : DMS- 1440

Scenario: User copies an enforced document and validates the field values - Should run after Documentcreation.feature TC-2 only
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
        | Document Type | Acting As |
        | 4 Way         | PB        |
    When User select unique parties as Client1,PrimeBroker2
        | Clients 1    | Prime Broker 2 |
        |CHECKOUT PAYMENTS GROUP LIMITED |  CHOWGULE AND COMPANY PRIVATE LIMITED    |
    Then User clicks on Next button
    Then User clicks on Next button
    Then User select rules in Enforcement rule
    And User will click on the CK editor and type text into document content
        | Content                     |
        | Test text for Document Term |
    Then User clicks on Next button
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
        | Asset Class | Product Family | Product |
        | FX          | Exotic Options | Double Barrier  |
    And User adds Currencies
    And User enables Tenor
    * User will input Auth Tenor value
        | Auth Value |
        | 3          |
    * User will select tenor in Auth Tenor
        | Auth Tenor |
        | Years      |
    And User clicks on Add Auth Line
    Then User clicks on Next button
    * User will input Calculation Type
        | Calculation Type |
        | NOP              |
    * User will input Limit Value
        | Limit Value |
        | 2           |
    * User will input Netting Type
        | Netting Type |
        | Greater      |
    * User will input Delta
        | Delta |
        | No    |
    * User will input Product family
        | Product Family |
        | Cash           |
    * User will input Exclude CLS from calculation
        | Exclude CLS |
        | No          |
    And User clicks on Next button
    And User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    Then User waits for some time, refreshes the page and validates the status
    Then User validates the Copy icon and clicks on it
    Then User select acting as
        | Acting As |
        | PB        |
    Then User validate the allowed currency
    Then Verifies the Document Template field
    When User select unique parties as Client1,PrimeBroker2
        | Clients 1    | Prime Broker 2 |
        |CHOWGULE AND COMPANY PRIVATE LIMITED |  CHECKOUT PAYMENTS GROUP LIMITED        |
    Then User clicks on Next button
    Then User clicks on Next button
    Then User validates the enforcement data
    Then Verify renaming of Legal term to document terms
    Then User clicks on Next button
    Then User validates the Document terms data
        |Do not edit this|
    Then User clicks on Auth Scope Tab
    Then User validates Auth Scope data
    Then User clicks on Next button
    Then User validates data in Limit Scope
    And User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    Then User waits for some time, refreshes the page and validates the status


Scenario: Validate renaming while editing 4 Ways Document.
    Given User is on Document Page
    When User set the filter on the all document screen
        |filter|
        |draft |
    Then user validates copy icon should not be there
