@376 @698 @809
Feature: Workflow for Create New Document
  @smoke
  Scenario: Create Document screen has all the elements
    Given User is on Document Page
    And User will be redirected to create new document screen after clicking Create New Document button
    Then User will be able to see all the elements on the Create New Document screen
    And User is able to type into all the fields

  @smoke
  Scenario Outline: User is able to create a new document and is approved
    Given User is on Document Page
    When User clicks on Create New Document
    Then User select <Document Type> document type
    Then User select <Acting As> acting as
    And User select parties as Prime Broker & Clients
    Then User clicks on Next button
    Then User select participants in Approval workflow
    Then User select rules in Enforcement rule
    Then User enters terms in Legal Terms
    Then User add Auth line in Auth Scope
    Then User select limits in Limit Scope
    Then User Final Preview & Submit the Document
    Examples:
      | Document Type |  | Acting As |
      | 4 Way         |  | PB        |

  @smoke
  Scenario: User is able to approve a Document
    Given User will go to Document screen
    And User will search by scrolling for document to be approved
    Then User will be click on edit icon from action column for the document
    Then user will verify all the details filled for approval
    And User is able to approve the document