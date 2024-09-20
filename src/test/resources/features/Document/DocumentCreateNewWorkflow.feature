@DocumentCreation @Regression
@document_type=4-way
Feature: Workflow for Create New Document


  Scenario: User copies an enforced document and validates the field values
    Given User is on Document Page
#    When User clicks on Column Selection button
#    And User will search for column, selects it if not already selected and validates the same on Document listing screen
#      | Column Name    |
#      | PB-1 Legal Entity Name  |
#      | PB-2 Legal Entity Name  |
#      | Client-1 Legal Entity Name   |
#      | Client-2 Legal Entity Name   |
#    Then User creates a document through API
#      |Payload path|
#      |src/test/java/resources/DocCreation_4way.json|
#    Then User adds immediate enforcement rules via API
#    Then User adds General Terms via API
#    Then User adds LimitScope via API
#    Then User refreshes the document screen
#    And user will select Column Values on Document listing screen
#      |Column Name                   |value                        |
#      |PB-1 Legal Entity Name        |CITIGROUP INC.               |
#      |Client-1 Legal Entity Name    |Osttra                       |
#      |PB-2 Legal Entity Name        |Osttra                       |
#      |Client-2 Legal Entity Name    |CITIGROUP INC.               |
    Then User clicks on edit icon
    Then User clicks on document terms tab
    Then User will click on the CK editor and type text into document content
    | Document content             |
    | This is dummy data for Automation. Do not edit this. |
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
    Then User validates the Copy icon and clicks on it
    Then User select acting as
      | Acting As |
      | PB        |
    Then User validate the allowed currency
    Then Verifies the Document Template field
    Then User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1    | Prime Broker 2 |Clients 2                              |
      |CITIGROUP INC.  |Osttra        |  Osttra        |CITIC Capital China Partners III, L.P. |
    Then User clicks on Next button
    Then User clicks on document terms tab
    Then User validates the Document terms data
    Then User clicks on Auth Scope Tab
    Then User validates Auth Scope data
    Then User clicks on Next button
    Then User validates participants in Limit Scope
    And User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    Then User waits for some time, refreshes the page and validates the status
    Then user will select Column Values on Document listing screen
      |Column Name                   |value                        |
      |PB-1 Legal Entity Name        |CITIGROUP INC.               |
      |Client-1 Legal Entity Name    |Osttra                       |
      |PB-2 Legal Entity Name        |Osttra                       |
      |Client-1 Legal Entity Name    |CITIC Capital China Partners III, L.P.               |
  And User clicks on Terminate button



#    Then User clicks on Create New Document
#    Then User select document type,acting as
#      | Document Type | Acting As |
#      | 4 Way         | PB        |
#    When User select unique parties as Client1,PrimeBroker2
#      | Clients 1    | Prime Broker 2 |
#      |CHECKOUT PAYMENTS GROUP LIMITED |  CHOWGULE AND COMPANY PRIVATE LIMITED    |
#    Then User clicks on Next button
#    Then User clicks on Next button
#    Then User select rules in Enforcement rule
#    And User will fill the required legal terms
#      | Legal Terms              |
#      | Test text for Document Term |
#    Then User clicks on Next button
#    Then User clicks on Auth Scope Tab
#    Then User add Auth line in Auth Scope
#    Then User Add Asset Class, Product Family, Product to the Auth Scope
#      | Asset Class | Product Family | Product |
#      | FX          | Exotic Options | Future  |
#    And User adds Currencies
#    * User will input Auth Tenor value
#      | Auth Value |
#      | 3          |
#    * User will select tenor in Auth Tenor
#      | Auth Tenor |
#      | Years      |
#    And User clicks on Add Auth Line
#    Then User clicks on Next button
#    * User will input Calculation Type
#      | Calculation Type |
#      | NOP              |
#    * User will input Limit Value
#      | Limit Value |
#      | 2           |
#    * User will input Netting Type
#      | Netting Type |
#      | Greater      |
#    * User will input Delta
#      | Delta |
#      | No    |
#    * User will input Product family
#      | Product Family |
#      | Cash           |
#    * User will input Exclude CLS from calculation
#      | Exclude CLS |
#      | No          |
#    And User clicks on Preview & Submit tab
#    Then User Final Preview & Submit the Document
#    Then User waits for some time, refreshes the page and validates the status
#    Then User validates the Copy icon and clicks on it
#    Then User select acting as
#      | Acting As |
#      | PB        |
#    Then User validate the allowed currency
#    Then Verifies the Document Template field
#    When User select unique parties as Client1,PrimeBroker2
#      | Clients 1    | Prime Broker 2 |
#      |CHOWGULE AND COMPANY PRIVATE LIMITED |  CHECKOUT PAYMENTS GROUP LIMITED        |
#    Then User clicks on Next button
#    Then User clicks on Next button
#    Then User validates the enforcement data
#    Then Verify renaming of Legal term to document terms
#    Then User clicks on Next button
#    Then User validates the Document terms data
#    Then User clicks on Auth Scope Tab
#    Then User validates Auth Scope data
#    Then User clicks on Next button
#    Then User validates participants in Limit Scope
#    And User clicks on Preview & Submit tab
#    Then User Final Preview & Submit the Document
#    Then User waits for some time, refreshes the page and validates the status
#
#
#
#  Scenario: Create Document screen has all the elements
#    Given User is on Document Page
#    Then User clicks on Create New Document
#    Then User will be able to see all the elements on the Create New Document screen
#
#
#  Scenario: Verify User is able to search Document templates while creating a new document
#    Given User is on Document Page
#    Then User clicks on Create New Document
#    Then User select document type,acting as
#      | Document Type | Acting As |
#      | 4 Way         | PB        |
#    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
#      | Prime Broker 1 |
#      |osttra|
#    When Verify Document templates dropdown
#    When Verify user is able to select Templates
#      |Templates|
#      |document template osttra|
#
#  Scenario: Verify User is able to preview Document templates  while creating a new document
#    Given User is on Document Page
#    Then User clicks on Create New Document
#    Then User select document type,acting as
#      | Document Type | Acting As |
#      | 4 Way         | PB        |
#    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
#      | Prime Broker 1 |
#      |osttra|
#    When Verify Document templates dropdown
#    When Verify user is able to select Templates
#      |Templates|
#      |Autotest|
#    When Verify user is able to see Template Preview
#    When Verify ApprovalWorkflow , Enforcement Rule , Legal Term Text and dropdown button are visible of templates
#
#  Scenario: Verify User is able to add Document templates while creating a new document
#    Given User is on Document Page
#    Then User clicks on Create New Document
#    Then User select document type,acting as
#      | Document Type | Acting As |
#      | 4 Way         | PB        |
#    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
#      | Prime Broker 1 |
#      |osttra|
#    When Verify Document templates dropdown
#    When Verify user is able to select Templates
#      |Templates|
#      |document template osttra|
#    When Verify user is able to see Template Preview
#    When Verify ApprovalWorkflow , Enforcement Rule , Legal Term Text and dropdown button are visible of templates
#    When verify prefilled data
#
#
#  Scenario: Verify reset currency changes in auth scope
#    Given User is on Document Page
#    Then User clicks on Create New Document
#    Then User select document type,acting as
#      | Document Type | Acting As |
#      | 4 Way         | PB      |
#    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
#      | Prime Broker 1 |
#      |osttra|
#    Then User clicks on Next button
#    Then User add Auth line in Auth Scope
#    Then Verify user able to add currency
#      |currency list|
#      |AED|
#      |BHD|
#      |BIF|
#      |CMP|
#    Then Verify user able to remove currency
#      |remove currency list|
#      |BHD|
#      |BIF|
#    And User will submit the changes