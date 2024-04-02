@PRF @document_type=4-way
@CopyDocument
Feature: Expand All Functionality in Auth Scope - This Script should run after PG_expandAll

Scenario: User creates a new document and Copies it and validates the fields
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
    And User will fill the required legal terms
        | Legal Terms              |
        | Test text for Document Term |
    Then User clicks on Next button
    Then User add Auth line in Auth Scope
    * User will select Auth Product Group
        | Auth Product Group |
        | TestAutomationAuth |
    And User adds Currencies
    * User will input Auth Tenor value
        | Auth Value |
        | 3          |
    * User will select tenor in Auth Tenor
        | Auth Tenor |
        | Years      |
    And User clicks on Add Auth Line
    Then User clicks on Next button
    Then User clicks on Limit Scope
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
    Then User Final Preview & Submit the Document
    Then User waits for 1 minute, refreshes the page and validates the status
    Then User validates the Copy icon and clicks on it
    Then User select acting as
        | Acting As |
        | PB        |
    When User select unique parties as Client1,PrimeBroker2
        | Clients 1    | Prime Broker 2 |
        |CHOWGULE AND COMPANY PRIVATE LIMITED |  CHECKOUT PAYMENTS GROUP LIMITED        |
    Then User clicks on Next button
    Then User clicks on Next button
    Then User clicks on Next button
    Then User validates the Document terms
    Then User validates Auth Scope data
    Then User clicks on Next button
    Then User validates participants in Limit Scope

