@DMS-378 @DMS-555 @document
Feature: Workflow for Document Template Page Validation

  @DocumentTemplatePageWorkflow
  Scenario: User is able to navigate to Document Template Page
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Document Template
    And Verifies the Document Template Page