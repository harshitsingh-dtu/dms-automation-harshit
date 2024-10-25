@currencygroup @CurrencygroupValidationworkflow
@Regression @Sanity
Feature: Workflow of Currency group update screen

  @TC=1341 @TC=6138
  Scenario: User is able to create new currency group
    Given User is on the Currency screen
    When User go to create new group screen
    And User types the group name
      | group name    |
      |test_auto_|
    And User types the organization name
      |organisation name|
      |OSTTRA|
    And User will search for the currency and select them
      |currency list|
      |BDT|
      |AFN|
      |ALL|
    And User will submit the changes
    Then User will check the notification for create currency group

    @TC-1341 @TC=6138
    Scenario: User is able to create new currency pair group
    Given User is on the Currency pair screen
    When User go to create new group screen
    And User types the currency pair group name
      | group name         |
      | test_auto_pair_|
    And User types the organization name
      |organisation name|
      |OSTTRA|
    And User will search for the currency pair and select them
      |currency list|
      |AUD-DKK|
      |AUD-ISk|
      |AUD-JPY|
    And User will submit the changes
    Then User will check the notification for create currency group

  @TC-1342 @TC-6187
  Scenario: User is able to remove all the currencies
    Given User is one the currency group update screen
      |search currency group|
      |test_auto|
    And Verify if the User is able to deselect all the currencies at the same time using 'Remove All'

  @TC-1342 @TC-6187
  Scenario: User is able to remove all the currencies pair
    Given User is on the Currency pair screen
    When User searches for the currency pair group
      |group name|
      |test_auto_pair_|
    And User reaches the update screen
    Then Verify if the User is able to deselect all the currencies at the same time using 'Remove All'

  @TC-6191 @TC-6187
  Scenario: User is able to update the currency group
    Given User is on the Currency screen
    When User searches for the currency group
      |group name|
      |test_auto_|
    And User reaches the update screen
    Then User will search for the currency and select them
      |currency list|
      |BTN|
      |BWP|
      |BYN|
    And User will remove the currency after searching them
      |remove currency list|
      |BWP|
      |BYN|
    And User will submit the changes

@TC-6191 @TC-6187
  Scenario: User is able to update the currency pair group
    Given User is on the Currency pair screen
    When User searches for the currency pair group
      |group name|
      |test_auto_pair_|
    And User reaches the update screen
    Then User will search for the currency pair and select them
      |currency list|
      |AUD-COP|
      |AUD-CZK|
      |AUD-DKK|
    And User will remove the currency pair after searching them
      |remove currency list|
      |AUD-CZK|
      |AUD-DKK|
    And User will submit the changes


  @TC-1343 @TC-6152
  Scenario: User is able to delete existing currency pair
    Given User is on the Currency screen
    When User searches for the currency group
      |search currency group|
      |test_auto_|
    And User is able to delete the existing currency group

  @TC-1343 @TC-6152
  Scenario: User is able to delete existing currency pair
    Given User is on the Currency pair screen
    When User searches for the currency pair group
      |group name|
      | test_auto_pair_|
    Then User is able to delete the existing currency pair group