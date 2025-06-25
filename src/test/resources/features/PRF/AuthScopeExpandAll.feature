@PRF @document_type=4-way
@AuthScope_ExpandAll
Feature: Expand All Functionality in Auth Scope - This Script should run after PG_expandAll

@TC-2573
Scenario: User creates a new document and verifies Expand/Collapse All functionality for Auth scope
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
        | Document Type | Acting As |
        | 4 Way         | PB        |
    When User select unique parties as Client1,PrimeBroker2
        | Clients 1    | Prime Broker 2 |
        |Acuitas Group Holdings LLC |  CHECKOUT PAYMENTS GROUP LIMITED    |
    Then User clicks on Next button
    Then User clicks on Next button
    Then User select rules in Enforcement rule
    Then User clicks on Auth Scope Tab
    * User will select Auth Product Group
        | Auth Product Group |
        | TestAutomationAuth |
    And User adds Currencies
    And User will submit the changes
    And User enables Tenor
    * User will input Auth Tenor value
        | Auth Value |
        | 3          |
    * User will select tenor in Auth Tenor
        | Auth Tenor |
        | Years      |
    And User clicks on Add Auth Line
    And Clicks on ExpandAll button
    And User validates product lines are expanded
    And User validates CollapseAll button
    And User Deletes Product Line to the product group
    And User Deletes Product Line to the product group
    And User validates CollapseAll button should not be there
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
    Then User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    Then User waits for some time, refreshes the page and validates the status

@TC-2574
Scenario: Validates the expand All functionality when all attributes are already expanded of Draft Document (Run TC-1 of DocumentCreation before this)
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
        | Document Type | Acting As |
        | 4 Way         | PB        |
    When User select unique parties as Client1,PrimeBroker2
        | Clients 1    | Prime Broker 2 |
        |CHECKOUT PAYMENTS GROUP LIMITED |  Acuitas Group Holdings LLC    |
    Then User clicks on Next button
    Then User clicks on Auth Scope Tab
    * User will select Auth Product Group
        | Auth Product Group |
        | TestAutomationAuth |
    And User adds Currencies
    And User enables Tenor
    * User will input Auth Tenor value
        | Auth Value |
        | 3          |
    * User will select tenor in Auth Tenor
        | Auth Tenor |
        | Years      |
    And User clicks on Add Auth Line
    Then User clicks on Expand Icon
    Then User validates CollapseAll button
    Then User clicks on Next button

@TC-2575
Scenario: Validates the expand All functionality when some attributes are already expanded of Draft Document (Run TC-1 of DocumentCreation before this)
    Given User is on Document Page
    Then User set the filter for which edit button should be visible
        |filter|
        |draft|
    Then User clicks on edit icon
    Then User clicks on Auth Scope Tab
    Then User clicks on one Expand Icon and validates it
    Then Clicks on ExpandAll button
    And User validates product lines are expanded
    And User validates CollapseAll button

@TC-2577
Scenario: Validates the expand All functionality when some attributes are already expanded of Enforced Document
    Given User is on Document Page
    Then User set the filter for which edit button should be visible
        |filter|
        |Enforced|
    Then User clicks on edit icon
    And User select Action type in the edit pop up screen
        |action type|
        |Edit Documents|
    And click on the submit button on the edit pop up screen
    Then User clicks on Auth Scope Tab
    Then User clicks on one Expand Icon and validates it
    Then Clicks on ExpandAll button
    And User validates product lines are expanded
    And User validates CollapseAll button