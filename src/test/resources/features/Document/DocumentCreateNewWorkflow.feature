@DMS-376 @DMS-698 @DMS-809 @Document
@smoke
Feature: Workflow for Create New Document

  Scenario: Create Document screen has all the elements
    Given User is on Document Page
    Then User will be able to see all the elements on the Create New Document screen

  Scenario: User is able to create a new document and is approved
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1           | Prime Broker 2 | Clients 2              |
      | OSTTRA         | 3243575 CANADA INC. | CITIGROUP      | 1355 STORM PARKWAY LLC |
    Then User clicks on Next button
    Then User select participants in Approval workflow
    Then User select rules in Enforcement rule
    Then User enters terms in Legal Terms
      | Legal Terms      |
      | Sample test text |
    Then User add Auth line in Auth Scope
    * User will select Auth Product Group
      | Auth Product Group |
      | DemoGroup222127    |
    * User will add Currencies
      | Currencies Group |
      | auto_test        |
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