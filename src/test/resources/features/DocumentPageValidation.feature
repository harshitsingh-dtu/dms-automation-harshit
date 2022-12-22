Feature: Workflow for Document Page Validation

  @DocumentCreateWorkflow
  Scenario: User is able to navigate to Document Page
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Document
    And Verifies the Documents Page
