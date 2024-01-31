@PRF
@DocumentTerms

Feature: Renaming of 'Legal Term' changed to 'Document Terms' : DMS-1384
  Scenario: Validate renaming on while 4 Ways Document creation.

    Given User is on Document Page
    When User clicks on Create New Document
    And User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    And User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1    | Prime Broker 2 | Clients 2  |
      |Birla group holdings|CARBON STREAMING CORPORATION |  CANADA INC.    | Birla group holdings |
    And User clicks on Next button
    Then Verify renaming of Legal term to document terms


  Scenario: Validate renaming while editing 4 Ways Document.

    Given User is on Document Page
    When User set the filter on the all document screen
      |filter|
      |draft |
    And Search for document version and click on edit button on the all document screen
      |document ID|
      |4W-579401-A-001|
    Then Verify renaming of Legal term to document terms


  Scenario:Validate renaming on submit & preview tab
    Given User is on Document Page
    When User clicks on Create New Document
    And User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    And User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1    | Prime Broker 2 | Clients 2  |
      |CANADA INC.|CANADA INC.|  CARBON STREAMING CORPORATION    | Birla group holdings |
    And User clicks on Next button
    And User on Final Preview & Submit tab of Document
    Then Verify renaming of Legal term to document terms on final submit & preview

  Scenario: Validate renaming while Document template creation

    Given User will go to Document template screen
    When User will be redirected to create screen after clicking create New template button
    And User input details to create a new Document Template
      | Template Name      | Organisation          | Doc Type |
      | TestDemoTemp0803 | ATLANTIC EQUITIES LLP | 4 way    |
    And User will click next and gets redirected to other create screen
    Then Verify renaming of Legal term to document terms


  Scenario: Validate renaming while Document template updation

    Given User will go to Document template screen
    When User will search for the document template
      | Document Name   |
      | TestDemoTemp0803 |
    And User will reach the document template update screen
    Then Verify renaming of Legal term to document terms

  Scenario: Validate renaming in copied document

    Given User is on Document Page
    When User set the filter on the all document screen
      |filter|
      |Enforced |
    And User click on copy icon
    And User select acting as
     | Acting As |
     | PB        |
    And User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1    | Prime Broker 2 | Clients 2  |
      |OSTTRA|CARBON STREAMING CORPORATION |  CANADA INC.    | Birla group holdings |
    And User clicks on Next button
    Then Verify renaming of Legal term to document terms
    Then Verify renaming of Legal term to document terms




