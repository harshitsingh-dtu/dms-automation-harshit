@DMS-376 @DMS-698 @DMS-809 @Document
@smoke
@dmsphase1 @document_type=4-way
Feature: Workflow for Create New Document

  Scenario: Create Document screen has all the elements
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User will be able to see all the elements on the Create New Document screen

  Scenario: User is able to create a new document and is approved
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 |
      |osttra|
    Then User clicks on Next button
    Then User select participants in Approval workflow
    Then User select rules in Enforcement rule
    Then User enters terms in Legal Terms
      | Legal Terms      |
      | Sample test |
    Then User add Auth line in Auth Scope
    * User will select Auth Product Group
      | Auth Product Group |
      |Sample_test1|
    * User will add Currencies
      | Currencies Group |
      |sample_currency2|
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


  Scenario: Verify User is able to search Document templates while creating a new document
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 |
      |osttra|
    When Verify Document templates dropdown
    When Verify user is able to select Templates
      |Templates|
      |document template osttra|

  Scenario: Verify User is able to preview Document templates  while creating a new document
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 |
      |osttra|
    When Verify Document templates dropdown
    When Verify user is able to select Templates
      |Templates|
      |Autotest|
    When Verify user is able to see Template Preview
    When Verify ApprovalWorkflow , Enforcement Rule , Legal Term Text and dropdown button are visible of templates

  Scenario: Verify User is able to add Document templates while creating a new document
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 |
      |osttra|
    When Verify Document templates dropdown
    When Verify user is able to select Templates
      |Templates|
      |document template osttra|
    When Verify user is able to see Template Preview
    When Verify ApprovalWorkflow , Enforcement Rule , Legal Term Text and dropdown button are visible of templates
    When verify prefilled data


  Scenario: Verify reset currency changes in auth scope
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB      |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 |
      |osttra|
    Then User clicks on Next button
    Then User add Auth line in Auth Scope
    Then Verify user able to add currency
      |currency list|
      |AED|
      |BHD|
      |BIF|
      |CMP|
    Then Verify user able to remove currency
      |remove currency list|
      |BHD|
      |BIF|
    And User will submit the changes