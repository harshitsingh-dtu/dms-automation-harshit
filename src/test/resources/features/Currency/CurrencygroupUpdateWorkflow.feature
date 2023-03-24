@DMS-14 @smoke
Feature: Workflow of Currency group update screen

  Scenario: user is able to create and update the currency group
    Given User is on the Currency screen
    And User searches for the currency group and delete if present
      |search currency group|
      |auto_test|
    And User go to create new group screen
    When User types the group name
    |group name|
    |auto_test |
    And User types the organization name
    |organization name|
    |JPMORGAN CHASE & CO.|
    And User will search for the currency and select them
    |currency list|
    |ZWD|
    |SIT|
    |MRO|
    And User will submit the changes
    And User will go to currency group listing screen
    And User will search for the new created currency group
      |group name|
      |auto_test |
    Then User reaches the update screen
    And User will search for the currency and select them for the updated screen
    |updated currency list|
    |AED|
    |LVL |
    |BDF |
    And User will remove the currency after searching them
    |remove currency list|
    |ZWD|
    |MRO|
    |SIT|
    And User will submit the changes

  Scenario: user is able to create and update the currency pair group
    Given User is on the Currency pair screen
    And User searches for the currency group and delete if present
      |search currency group|
      |auto_test|
    And User go to create new group screen
    When User types the group name
      |group name|
      |auto_test |
    And User types the organization name
      |organization name|
      |JPMORGAN CHASE & CO.|
    And User will search for the currency pair and select them
    |currency list|
    |AUD-RUB|
    |GBP-TRY|
    |USD-LVL|
    And User will submit the changes
    And User will go to currency pair group listing screen
    And User will search for the new created currency group
      |group name|
      |auto_test |
    Then User reaches the update screen
    And User will search for the currency pair and select them for the updated screen
      |updated currency list|
    |CAD-SAR|
    |BRL-GBP|
    And User will remove the currency pair after searching them
      |remove currency list|
    |AUD-HKD|
    |SGD-HKD|
    |JPY-MXN|
    And User will submit the changes

  @CurrencyUpdateValidationWorkflow
  Scenario: User is able to update the currency group
    Given User is on the Currency screen
    When User searches for the currency group
      |group name|
      |auto_test |
    And User reaches the update screen
    Then User will search for the currency and select them
    And User will remove the currency after searching them
    And User will submit the changes

  @CurrencyUpdateValidationWorkflow
  Scenario: User is able to update the currency group information
    Given User is on the Currency screen
    When User searches for the currency group
    And User reaches the update screen
    Then User will change the currency group name
    And User will change the organization
    And User will submit the changes

  Scenario: User is able to update the currency pair group
      Given User is on the Currency pair screen
      When User searches for the currency pair group
      And User reaches the update screen
      Then User will search for the currency pair and select them
      And User will remove the currency pair after searching them
      And User will submit the changes

  Scenario: User is able to create new currency group
    Given User is on the Currency screen
    When User go to create new group screen
    And User types the group name
    And User types the organization name
    And User will search for the currency and select them
    And User will submit the changes
    Then User will go to currency group listing screen
    And User will search for the new created currency group
#    check if the currency is present

  Scenario: User is able to create new currency pair group
    Given User is on the Currency screen
    When User go to create new group screen
    And User types the currency pair group name
    And User types the organization name
    And User will search for the currency pair and select them
    And User will submit the changes
    Then User will go to currency pair group listing screen
    And User will search for the new created currency  pair group

