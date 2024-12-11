@CreateDocument @MR @document_type=4-way
Feature: Copying an enforced document and validating the copied data : DMS- 1440

Scenario: TC-1 User creates a draft Document
    Given User clicks on Create New Document
    Then User select document type,acting as
        | Document Type | Acting As |
        | 4 Way         | PB        |
    When User select unique parties as Client1,PrimeBroker2
        | Clients 1    | Prime Broker 2 |
        |AURIOLUS FINVEST PRIVATE LIMITED |  Datavail Corporation    |
    Then User clicks on Next button
    Then User clicks on Next button
    Then User select rules in Enforcement rule
    Then User clicks on Next button
    Then User clicks on Next button
    Then User add Auth line in Auth Scope
    Then User Add Asset Class, Product Family, Product to the Auth Scope
        | Asset Class | Product Family | Product |
        | FX          | Exotic Options | Future  |
    And User adds Currencies
    * User will input Auth Tenor value
        | Auth Value |
        | 3          |
    * User will select tenor in Auth Tenor
        | Auth Tenor |
        | Years      |
    And User clicks on Add Auth Line
    Then User clicks on Next button

Scenario: TC-2 User creates an enforced document
    Given User clicks on Create New Document
    Then User select document type,acting as
        | Document Type | Acting As |
        | 4 Way         | PB        |
    When User select unique parties as Client1,PrimeBroker2
        | Clients 1    | Prime Broker 2 |
        |CHECKOUT PAYMENTS GROUP LIMITED |  Datavail Corporation    |
    Then User clicks on Next button
    Then User clicks on Next button
    Then User select rules in Enforcement rule
    Then User clicks on Next button
    Then User clicks on Next button
    Then User add Auth line in Auth Scope
    Then User Add Asset Class, Product Family, Product to the Auth Scope
        | Asset Class | Product Family | Product |
        | FX          | Exotic Options | Future  |
    And User adds Currencies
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
    Then User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    Then User waits for some time, refreshes the page and validates the status

Scenario: User copies an enforced document and creates a draft version
    Given User validates the Copy icon and clicks on it
    Then User select acting as
        | Acting As |
        | PB        |
    When User select unique parties as Client1,PrimeBroker2
        | Clients 1    | Prime Broker 2 |
        |CHOWGULE AND COMPANY PRIVATE LIMITED |  CHECKOUT PAYMENTS GROUP LIMITED        |
    Then User clicks on Next button
    Then User clicks on Next button

