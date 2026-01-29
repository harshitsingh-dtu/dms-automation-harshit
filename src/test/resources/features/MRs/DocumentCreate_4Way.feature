@4WayDocumentCreation @document_type=4-way
@Global_MRs
Feature: Workflow for Create New 4 way Draft Document

  @US=DMGS-5909
  Scenario: User creates a 4way draft document
    Given User is on Document Page
    When User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    Then User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1                       | Clients 1                            | Prime Broker 2 |Clients 2     |
      |OSTTRA INDIA SERVICES PRIVATE LIMITED |OSTTRA INDIA SERVICES PRIVATE LIMITED |CITIGROUP INC.  |CITIGROUP INC. |
    Then User clicks on Next button

  @US=DMGS-5909 @US=DMGS-6758
  Scenario: User creates a 4way draft document by adding a Fund for client 2
    Given User is on Document Page
    When User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    Then User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1    | Prime Broker 2 |Clients 2     |
      |OSTTRA INDIA SERVICES PRIVATE LIMITED |CITIGROUP INC.        |CITIGROUP INC. |3G Fund, L.P. |
    And User clicks on Add fund button for client2
    Then User add the funds
      |Funds               |
      |1355 STORM PARKWAY LLC|
    And User clicks on Save button
    Then User clicks on Next button

