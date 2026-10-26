@document_type=DN @Global_MRs
@CurrencyGroup @DMGS-10005

Feature: Creating Currency group to select multiple currency group while DF creation

Scenario: User creates a currency group to select multiple currency group  while creating DF/Dn
    Given User is on the Currency screen
    When User go to create new group screen
    And User types the group name
      | group name    |
      |Automation_multi_Currency_01 |
    And User types the organization name
      |organisation name|
      |OSTTRA INDIA SERVICES PRIVATE LIMITED |
    And User will search for the currency and select them
      |currency list|
      |CHF|
      |CLF|
      |KZT|
      |ZMW|
      |ZAR|
      |SLL|
    And User will submit the changes
    Then User will check the notification for create currency group

  Scenario: User is able to create new currency pair group to select multiple currency group  while creating DF/Dn
    Given User is on the Currency screen
    Given User is on the Currency pair screen
    When User go to create new group screen
    And User types the currency pair group name
      | group name         |
      |Automation_Test_Multi_CurrPair_01|
    And User types the organization name
      |organisation name|
      |OSTTRA INDIA SERVICES PRIVATE LIMITED |
    And User will search for the currency pair and select them on Currency Pair Screen
      |currency list|
      |AUD-DOP|
      |USD-ZAR|
      |GBP-OMR|
      |EUR-USD|
    And User will submit the changes
    Then User will check the notification for create currency group
