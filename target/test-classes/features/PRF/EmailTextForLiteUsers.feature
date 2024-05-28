@PRF @document_type=4-way
@EmailText
Feature: Email text is been updated for Lite Users : DMS-1418

Scenario: Validate the text change for lite user for new Document
  Given User is on Document Page
  Then User clicks on Create New Document
  Then User select document type,acting as
    | Document Type | Acting As |
    | 4 Way         | PB        |
  When User select unique parties as Client1,PrimeBroker2
    | Clients 1                      | Prime Broker 2 |
    |CHECKOUT PAYMENTS GROUP LIMITED |  ATLANTIC EQUITIES LLP    |
  Then User clicks on Next button
  Then User validate the "Notification recipient email ID" text
  Then User clicks on Next button
  Then User select rules in Enforcement rule
  Then User clicks on Preview & Submit tab
  Then User Final Preview & Submit the Document
  Then User waits for some time, refreshes the page and validates the status

  Scenario: Validate the text change for lite user for a copied Document
    Given User is on Document Page
    Then User validates the Copy icon and clicks on it
    Then User select acting as
      | Acting As |
      | PB        |
    When User select unique parties as Client1,PrimeBroker2
      | Clients 1                      | Prime Broker 2 |
      |CHECKOUT PAYMENTS GROUP LIMITED |  ANAND BHAWAN  |
    Then User clicks on Next button
    Then User validate the "Notification recipient email ID" text
    Then User clicks on Cancel button

  Scenario: Validate the text change for lite user for an existing Document
    Given User is on Document Page
    When User set the filter on the all document screen
      |filter|
      |draft |
    Then User clicks on edit icon
    Then User validate the "Notification recipient email ID" text


