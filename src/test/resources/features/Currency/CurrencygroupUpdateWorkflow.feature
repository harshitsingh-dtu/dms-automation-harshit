@DMS-14
@document_type=4-way
@currency
@smoke
Feature: Workflow of Currency group update screen
  @TC-1341 @regression
  Scenario: user is able to create and update the currency group
    Given User is on the Currency screen
    And User searches for the currency group and delete if present
      |search currency group|
      |auto_test_currency_group|
    And User go to create new group screen
    When User types the group name
      |group name|
      |auto_test_currency_group|
    And User types the organization name
      |organisation name|
      |osttra|
    And User will search for the currency and select them
      |currency list|
      |AED|
      |BHD|
      |BIF|
    And User will submit the changes
    Then User will check the notification for create currency group
    And User will search for the new created currency group
      |group name|
      |auto_test_currency_group|
    Then User reaches the update screen
    And User will search for the currency and select them for the updated screen
      |updated currency list|
      |cmp|
      |LVL |
      |crc|
    And User will remove the currency after searching them
      |remove currency list|
      |BHD|
      |BIF|
    And User will submit the changes
    Then User will check the notification for update currency group

  @TC-1341 @regression
  Scenario: user is able to create and update the currency pair group
    Given User is on the Currency pair screen
    And User searches for the currency group and delete if present
      |search currency group|
      |auto_test_currencypair_group|
    And User go to create new group screen
    When User types the group name
      |group name|
      |auto_test_currencypair_group|
    And User types the organization name
      |organisation name|
      |citigroup|
    And User will search for the currency pair and select them
      |currency list|
      |AUD-RUB|
      |GBP-TRY|
      |USD-LVL|
    And User will submit the changes
    And User will search for the new created currency group pair
      |group name|
      |auto_test_currencypair_group|
    Then User reaches the update screen
    And User will search for the currency pair and select them for the updated screen
      |updated currency list|
      |CAD-SAR|
      |BRL-GBP|
    And User will remove the currency pair after searching them
      |remove currency list|
      |CAD-SAR|
      |BRL-GBP|
    And User will submit the changes


  Scenario: User is able to update the currency group
    Given User is on the Currency screen
    When User searches for the currency group
      |group name|
      |auto_test_currency_group|
    And User reaches the update screen
    Then User will search for the currency and select them
      |currency list|
      |ZWD|
      |SIT|
      |MRO|
    And User will remove the currency after searching them
      |remove currency list|
      |SIT|
      |MRO|

    And User will submit the changes


  Scenario: User is able to update the currency group information
    Given User is on the Currency screen
    When User searches for the currency group
      |search currency group|
      |auto_test_currency_group|
    And User reaches the update screen
    Then User will change the currency group name
      |group name|
      |AutoTest 444|
    And User will submit the changes

  Scenario: User is able to update the currency pair group
    Given User is on the Currency pair screen
    When User searches for the currency pair group
      |group name|
      |auto_test_currencypair_group|
    And User reaches the update screen
    Then User will search for the currency pair and select them
      |currency list|
      |AUD-DKK|
      |AUD-ISk|
      |AUD-JPY|
    And User will remove the currency pair after searching them
      |remove currency list|
      |AUD-ISk|
      |AUD-JPY|
    And User will submit the changes

  Scenario: User is able to create new currency group
    Given User is on the Currency screen
    When User go to create new group screen
    And User types the group name
      | group name    |
      |test_auto_|
    And User types the organization name
      |organisation name|
      |citigroup|
    And User will search for the currency and select them
      |currency list|
      |ZWD|
      |SIT|
      |MRO|
    And User will submit the changes
    And User will search for the new created currency group
      | group name  |
      |test_auto_|


  Scenario: User is able to create new currency pair group
    Given User is on the Currency pair screen
    When User go to create new group screen
    And User types the currency pair group name
      | group name         |
      | test_auto_pair_|
    And User types the organization name
      |organisation name|
      |citigroup|
    And User will search for the currency pair and select them
      |currency list|
      |AUD-DKK|
      |AUD-ISk|
      |AUD-JPY|
    And User will submit the changes
    And User will search for the new created currency  pair group
      | group name      |
      | test_auto_pair_|

  @TC-1343
  Scenario: User is able to delete existing currency group
    Given User is on the Currency screen
    When User searches for the currency group
      |search currency group|
      |test_auto_|
    Then User is able to delete the existing currency group

  @TC-1343
  Scenario: User is able to delete existing currency pair group
    Given User is on the Currency pair screen
    When User searches for the currency pair group
      |group name|
      | test_auto_pair_|
    Then User is able to delete the existing currency pair group