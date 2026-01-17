@CurrencyGroupUpdates @Regression @US=DMGS-7309

Feature: Update of currency type of JPY and USD

  @TC=03  @TC=06
  Scenario: User is able to validate JPY and USD have a currency type as Deliverable and able to make a currency group
    Given User is on the Currency screen
    When User go to create new group screen
    And User types the group name
      | group name  |
      | Test_GrpS01 |
    And User types the organization name
      | organisation name |
      | All Organisations |
    And User will search for the currency and select them
      | currency list |
      | JPY           |
    And User will validate whether the currency list values are deliverable
      | JPY |
    And User will search for the currency and select them
      | currency list |
      | USD           |
    And User will validate whether the currency list values are deliverable
      | USD |
    Then User clicks on Cancel button




