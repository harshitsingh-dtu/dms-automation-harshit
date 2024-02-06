@DMS-376 @DMS-698 @DMS-809 @Document
@smoke
@dmsphase1
Feature: Workflow for Create New Document

  Scenario: Create Document screen has all the elements
    Given User is on Document Page
    Then User clicks on Create New Document
    #Then User will be able to see all the elements on the Create New Document screen

  Scenario: User is able to create a new document and is approved
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1                       | Prime Broker 2      | Clients 2            |
      |anand bhawan |1355 STORM PARKWAY LLC|AWC Process Solutions Ltd.|osttra|
    Then User clicks on Next button
    Then User select participants in Approval workflow
    Then User select rules in Enforcement rule
    Then User enters terms in Legal Terms
      | Legal Terms      |
      | Sample test text |
    Then User add Auth line in Auth Scope
    * User will select Auth Product Group
      | Auth Product Group |
      |TestDemoTemp0802|
    * User will add Currencies
      | Currencies Group |
      |qa currency group|
    * User will input Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    * User will click on Add Auth Line and click Next
    Then User select limits in Limit Scope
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

  @TC-195 @TC-1429 @TC-1234 @TC-1234 @TC-1234 @TC-1234

  Scenario: Verify User is able to search Document templates while creating a new document
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1                       | Prime Broker 2      | Clients 2            |
      |Acuitas Group Holdings LLC |1355 STORM PARKWAY LLC|CITIGROUP INC.|osttra|
    When Verify Document templates dropdown
    When Verify user is able to select Templates
      |Templates|
      |Atuto_Test_Temp|

  Scenario: Verify User is able to preview Document templates  while creating a new document
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1                       | Prime Broker 2      | Clients 2            |
      |Acuitas Group Holdings LLC |1355 STORM PARKWAY LLC|CITIGROUP INC.|osttra|
    When Verify Document templates dropdown
    When Verify user is able to select Templates
      |Templates|
      |Atuto_Test_Temp|
    When Verify user is able to see Template Preview
    When Verify ApprovalWorkflow , Enforcement Rule , Legal Term Text and dropdown button are visible of templates

  Scenario: Verify User is able to add Document templates while creating a new document
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1                       | Prime Broker 2      | Clients 2            |
      |Acuitas Group Holdings LLC |1355 STORM PARKWAY LLC|CITIGROUP INC.|osttra|
    When Verify Document templates dropdown
    When Verify user is able to select Templates
      |Templates|
      |Atuto_Test_Temp|
    When Verify user is able to see Template Preview
    When Verify ApprovalWorkflow , Enforcement Rule , Legal Term Text and dropdown button are visible of templates
    When verify prefilled data
#    Then User clicks on Next button
#    Then Verify user is on Edit Document page

#Change parties combination should be unique
  Scenario: Verify reset currency changes in auth scope
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | Client      |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1                       | Prime Broker 2      | Clients 2 |
      |osttra|BANK OF AMERICA CORPORATION|CIMPRESS PUBLIC LIMITED COMPANY |ASTARCAPITAL LTD|
    Then User clicks on Next button
    Then User add Auth line in Auth Scope
    Then Verify user able to add currency
      |currency list|
      |AED|
      |BHD|
      |BIF|
    Then Verify user able to remove currency
      |remove currency list|
      |BHD|
      |BIF|
    And User will submit the changes
    And User clicks on Next button