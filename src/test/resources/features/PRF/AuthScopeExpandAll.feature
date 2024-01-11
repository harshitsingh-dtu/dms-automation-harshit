@PRF
@AuthScope_ExpandAll
Feature: Expand All Functionality in Auth Scope - This Script should run after PG_expandAll

Scenario: User creates a new document and verifies Expand/Collapse All functiionality for Auth scope
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
        | Document Type | Acting As |
        | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
        | Prime Broker 1 | Clients 1    | Prime Broker 2 | Clients 2  |
        |CITIGROUP INC. |Acuitas Group Holdings LLC |  OSTTRA    | Birla group holdings |
    Then User clicks on Next button
    Then User clicks on Next button
    Then User clicks on Next button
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
    And Clicks on ExpandAll button
    And User validates product lines are expanded
    And User validates CollapseAll button
    And User Deletes Product Line to the product group
    And User Deletes Product Line to the product group
    And User validates CollapseAll button should not be there
