@currencygroup @currencygroupvalidation
@document_type=4-way
Feature: Workflow of Currency group elements Validation

    @TC-1340
  Scenario: Validation of Currency /currency pair group elements on the screen
    Given User is on the Currency screen
    Then Create new group button is visible to the User
    And Organization filter is visible to the User
    And Search bar is visible to the User
    And Columns Currency group name, Organizations, Created On, Action is visible to the User
    And Delete button is visible to the User
    And Update button is visible to the user
    And User can reach to Currency Pair group screen
    Then Create new group button is visible to the User
    And Organization filter is visible to the User
    And Search bar is visible to the User
    And Columns Currency group name, Organizations, Created On, Action is visible to the User
    And Delete button is visible to the User
    And Update button is visible to the user

@TC-1340
  Scenario: Verify pagination
    Given User is on the Currency screen
    Then User can see showing page
    And User can see Records per page
    And User can see Total record count
    And when the user is on the first page then prev button should be disabled
    And when the user is on the last page then next button should be disabled
