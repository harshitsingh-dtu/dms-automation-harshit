@DMS-15 @DMS-117 @DMS-652
Feature: Workflow for Product Group Validation

  @smoke
  Scenario: User is able to navigate to Product Group Page
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Product Group
    And Verifies the Product Group Page