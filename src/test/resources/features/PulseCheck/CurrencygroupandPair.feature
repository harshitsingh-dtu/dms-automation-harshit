@document_type=4-way
@currency @PulseCheck

Feature: Verify the Currency Group/Pair creation and deletion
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

  Scenario: User is able to delete the currency group
    Given User is on the Currency screen
    When User searches for the currency group
      |search currency group|
      |test_auto_|
    Then User is able to delete the existing currency group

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
      | auto_test_pair_|

  Scenario: User is able to delete the currency pair group
    Given User is on the Currency pair screen
    When User searches for the currency pair group
      |group name|
      | auto_test_pair_|
    Then User is able to delete the existing currency pair group
