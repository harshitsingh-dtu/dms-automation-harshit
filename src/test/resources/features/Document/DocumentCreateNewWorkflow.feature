@DocumentCreation @Regression
@document_type=4-way
Feature: Workflow for Create New Document

@TC=2482 @TC=2495 @TC=2498 @TC=1748
Scenario: User creates a 4way document and enforce it
    Given User is on Document Page
    When User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name    |
      | PB-1 Legal Entity Name  |
      | PB-2 Legal Entity Name  |
      | Client-1 Legal Entity Name   |
      | Client-2 Legal Entity Name   |
    Then User creates a document through API
      |Payload path|
      |src/test/java/resources/DocCreation_4way.json|
    Then User adds immediate enforcement rules via API
    Then User adds General Terms via API
    Then User adds LimitScope via API
    Then User refreshes the document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                        |
      |PB-1 Legal Entity Name        |CITIGROUP INC.               |
      |Client-1 Legal Entity Name    |Osttra                       |
      |PB-2 Legal Entity Name        |Osttra                       |
      |Client-2 Legal Entity Name    |CITIGROUP INC.               |
    Then User clicks on edit icon
    Then User will use drag and drop option required for approval sequence and click next
    Then User clicks on document terms tab
    Then User will click on the CK editor and type text into document content
    | Document content             |
    | This is dummy data for Automation. Do not edit this. |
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
    And User clicks on Next button
    And User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    Then User waits for some time, refreshes the page and validates the status

@TC=2515 @TC=2522 @TC=2525 @TC=2526 @TC=2527 @TC-1751 @TC-2519 @TC-2521 @TC=2518 @TC=2520 @TC=2523 @TC=2524
Scenario: User copies the above document and terminates it.
    Given User is on Document Page
    Then user will select Column Values on Document listing screen
      |Column Name                   |value                        |
      |PB-1 Legal Entity Name        |CITIGROUP INC.               |
      |Client-1 Legal Entity Name    |Osttra                       |
      |PB-2 Legal Entity Name        |Osttra                       |
      |Client-2 Legal Entity Name    |CITIGROUP INC.                 |
    Then User validates the Copy icon and clicks on it
    Then User select acting as
      | Acting As |
      | PB        |
    Then User validates document type
    Then User validate the allowed currency
    Then Verifies the Document Template field
    Then User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1    | Prime Broker 2 |Clients 2                              |
      |Osttra  |Osttra        |  CITIC Capital China Partners III, L.P.        |CITIC Capital China Partners III, L.P. |
    Then User clicks on Next button
    Then User validates participants in Approval workflow in copied document
    Then User validates the enforcement data as immediate
    Then User clicks on document terms tab
    Then User validates the Document terms data
    Then User clicks on Auth Scope Tab
    Then User validates Auth Scope data
    Then User clicks on Next button
    Then User validates participants in Limit Scope
    And User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    Then User waits for some time, refreshes the page and validates the status

  @TC=2687
  Scenario: User terminates both the documents
    Given User is on Document Page
    Then user will select Column Values on Document listing screen
      |Column Name                   |value                        |
      |PB-1 Legal Entity Name        |CITIGROUP INC.               |
      |Client-1 Legal Entity Name    |Osttra                       |
      |PB-2 Legal Entity Name        |Osttra                       |
      |Client-2 Legal Entity Name    |CITIGROUP INC.                 |
    And User clicks on Terminate button
    Then User will select Acting as on the terminate confirmation pop up
      |acting as|
      |CITIGROUP INC.|
    Then click on submit button
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for terminating the document
    And User refreshes the document screen
    Then user will select Column Values on Document listing screen
      |Column Name                   |value                        |
      |PB-1 Legal Entity Name        |CITIGROUP INC.               |
      |Client-1 Legal Entity Name    |Osttra                       |
      |PB-2 Legal Entity Name        |CITIC Capital China Partners III, L.P.               |
      |Client-2 Legal Entity Name    |CITIC Capital China Partners III, L.P.               |
    And User clicks on Terminate button
     Then User will select Acting as on the terminate confirmation pop up
      |acting as|
      |CITIGROUP INC.|
    Then click on submit button
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for terminating the document
