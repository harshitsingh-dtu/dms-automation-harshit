@DMS-14
  @currency
@document_type=4-way
  @smoke
Feature: Workflow of Currency group elements Validation

  @TC-1340
  Scenario: Validation of Currency and Currency Pair screens visible to the user
    Given User is on the Currency screen
    Then User can reach to Currency group screen
    And User can reach to Currency Pair group screen

    @TC-1340
  Scenario: Validation of Currency group elements on the screen
    Given User is on the Currency screen
    Then Create new group button is visible to the User
    And Organization filter is visible to the User
    And Search bar is visible to the User
    And Columns Currency group name, Organizations, Created On, Action is visible to the User
    And Delete button is visible to the User
    And Update button is visible to the user

      @TC-1340
  Scenario: Validation of Currency Pair group elements on the screen
    Given User is on the Currency screen
    And User can reach to Currency Pair group screen
    Then Create new group button is visible to the User
    And Organization filter is visible to the User
    And Search bar is visible to the User
    And Columns Currency group name, Organizations, Created On, Action is visible to the User
    And Delete button is visible to the User
    And Update button is visible to the user

@TC-1342
  Scenario: verify the currency group functionality
    Given User is one the currency group update screen
    |search currency group|
    |auto_test_|
    Then Verify if the user is able to search for currencies using the predictive search
      |currency list|
      |AUD|
    And User is able to select currency in the currencies tab
      |currency list|
      |ZWD|
      |SIT|
      |MRO|
    And User is able to deselect currencies
      |remove currency list|
      |ZWD|
    And User is able to save the changes

    @TC-1342
    Scenario: User is able to remove all the currencies
      Given User is one the currency group update screen
        |search currency group|
        |auto_test_|
      And Verify if the User is able to deselect all the currencies at the same time using 'Remove All'



@TC-1340
  Scenario: Verify the currency Pair group functionality
    Given User is one the currency Pair group update screen
      | search currency group |
      |auto_test_pair_|
    Then user is able to search for currency pairs using predictive search bar
      |currency list|
      |AUD-TRY|
    And User is able to select currency in the currency Pair tab
      |currency list|
      |AUD-RUB|
      |GBP-TRY|
      |USD-LVL|
    And User is able to deselect currency Pair
      |currency list|
      |AUD-RUB|
    And User is able to save the changes

@TC-1340
  Scenario: Verify pagination
    Given User is on the Currency screen
    Then User can see showing page
    And User can see Records per page
    And User can see Total record count
    And when the user is on the first page then prev button should be disabled
    And when the user is on the last page then next button should be disabled
