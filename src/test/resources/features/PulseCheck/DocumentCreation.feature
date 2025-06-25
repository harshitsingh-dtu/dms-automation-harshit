@CreateDocument @document_type=4-way
@PulseCheck
Feature: Create a Document and enforce it

Scenario: User creates an enforced document
    Given User clicks on Create New Document
    Then User select document type,acting as
        | Document Type | Acting As |
        | 4 Way         | PB        |
    When User select the LEIs
        | Prime Broker 1   |  OSTTRA   |
        | Client 1         |  Random   |
        | Prime Broker 2   |  Datavail Corporation    |
        | Client 2         |  Random   |
    And Verify user is able to select Templates
        |Templates|
        |AutomationTest|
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
        | DSL              |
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
    Then User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    Then User will click on the approve button
    Then User will click submit button on the Approve confirmation pop up
    And User waits for some time, refreshes the page and validates the status

