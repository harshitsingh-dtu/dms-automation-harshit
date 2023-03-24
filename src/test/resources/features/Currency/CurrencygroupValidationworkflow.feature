@DMS-14 @smoke
Feature: Workflow of Currency group elements Validation

  Scenario: Validation of Currency and Currency Pair screens visible to the user
    Given User is on the Currency screen
    Then User can reach to Currency group screen
    And User can reach to Currency Pair group screen

  Scenario: Validation of Currency group elements on the screen
    Given User is on the Currency screen
    Then Create new group button is visible to the User
    And Organization filter is visible to the User
    And Search bar is visible to the User
    And Columns Currency group name, Organizations, Created On, Action is visible to the User
    And Delete button is visible to the User

  Scenario: Validation of Currency Pair group elements on the screen
    Given User is on the Currency screen
    And User can reach to Currency Pair group screen
    Then Create new group button is visible to the User
    And Organization filter is visible to the User
    And Search bar is visible to the User
    And Columns Currency group name, Organizations, Created On, Action is visible to the User
    And Delete button is visible to the User

#    create and update currency group
  Scenario: verify the currency group functionality
    Given User is one the currency group update screen
    |search currency group|
    |auto_test|
    Then Verify if the user is able to search for currencies using the predictive search
    And User is able to select currency in the currencies tab
      |currency list|
      |ZWD|
      |SIT|
      |MRO|
    And User is able to deselect currencies
      |remove currency list|
      |ZWD|
      |MRO      |
      |SIT      |
    And Verify if the User is able to deselect all the currencies at the same time using 'Remove All'
    And User is able to save the changes

#    create and update currency pair group
  Scenario: Verify the currency Pair group functionality
    Given User is one the currency Pair group update screen
    Then user is able to search for currency pairs using predictive search bar
    And User is able to select currency in the currency Pair tab
    And User is able to deselect currency Pair
    And User is able to deselect all the currency pair at the same time using 'Remove All'
    And User is able to save the changes
