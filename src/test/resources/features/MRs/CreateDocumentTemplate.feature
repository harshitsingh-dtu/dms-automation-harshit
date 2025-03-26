@Global_MRs @document_type=4-way
@CreateDocumentTemplate
Feature: Document template create new template workflows

  Scenario: Validate Document template functionality
    Given User will go to Document template screen
    And User will click on create new template button and get redirected to create new document template screen
    Then user will enter template name organisation name and Doctype
      |Template Name|Organisation Name|Doc Type |
      |Autotest     |OSTTRA           |4 Way     |
    And user will click on next button and redirected Update screen of Template screen
    And user will click on next button and redirected to Enforcement rule tab
    And User will click on the next button and reached the Legal term Screen.
    And User will click on Submit button and redirect to Document template listing screen
