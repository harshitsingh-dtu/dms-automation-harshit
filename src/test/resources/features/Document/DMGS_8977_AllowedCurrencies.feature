@DMGS8977 @Regression
Feature: User Story DMGS-8977 - Allowed Currencies & Authorization Scope Verification

  Background:
    Given User is on Document Page

  # TC-01, TC-02, TC-03
  @TC-01 @TC-02 @TC-03
  Scenario Outline: Create DF with specified Allowed Currencies and verify Authorization Scope
    Given User is on Document Framework Page
    And Click on create New Document Framework button
    When User selects Allowed Currencies as "<AllowedCurrencies>"
    And User clicks on Auth Scope Tab
    Then User verifies "<FX_Availability>" instruments are "<FX_Status>" in the Authorization Scope
    And User verifies "<Bullion_Availability>" instruments are "<Bullion_Status>" in the Authorization Scope

    Examples:
      | AllowedCurrencies | FX_Availability | FX_Status | Bullion_Availability | Bullion_Status |
      | FX                | FX              | available | Bullion              | hidden         |
      | Bullion            | FX              | hidden    | Bullion              | available      |
      | Both              | FX              | available | Bullion              | available      |

  # TC-04, TC-05, TC-06
  @TC-04 @TC-05 @TC-06
  Scenario Outline: Create Document (DN) with specified Allowed Currencies and verify Authorization Scope
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | DN            | PB        |
    When User selects Allowed Currencies as "<AllowedCurrencies>"
    And User clicks on Auth Scope Tab
    Then User verifies "<FX_Availability>" instruments are "<FX_Status>" in the Authorization Scope
    And User verifies "<Bullion_Availability>" instruments are "<Bullion_Status>" in the Authorization Scope

    Examples:
      | AllowedCurrencies | FX_Availability | FX_Status | Bullion_Availability | Bullion_Status |
      | FX                | FX              | available | Bullion              | hidden         |
      | Bullion            | FX              | hidden    | Bullion              | available      |
      | Both              | FX              | available | Bullion              | available      |

  # TC-07, TC-08, TC-09
  @TC-07 @TC-08 @TC-09
  Scenario Outline: Create 4 Ways with specified Allowed Currencies and verify Authorization Scope
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User selects Allowed Currencies as "<AllowedCurrencies>"
    And User clicks on Auth Scope Tab
    Then User verifies "<FX_Availability>" instruments are "<FX_Status>" in the Authorization Scope
    And User verifies "<Bullion_Availability>" instruments are "<Bullion_Status>" in the Authorization Scope

    Examples:
      | AllowedCurrencies | FX_Availability | FX_Status | Bullion_Availability | Bullion_Status |
      | FX                | FX              | available | Bullion              | hidden         |
      | Bullion            | FX              | hidden    | Bullion              | available      |
      | Both              | FX              | available | Bullion              | available      |

  # TC-10
  @TC-10 @Negative
  Scenario: Block adding Bullion instruments to FX-Only DF
    Given User is on Document Framework Page
    And Click on create New Document Framework button
    When User selects Allowed Currencies as "FX"
    And User clicks on Auth Scope Tab
    When User attempts to manually inject instrument "XAU" into Authorization Scope
    And User clicks on Next button
    Then User verifies the error message "Instrument does not adhere to allowed currencies"

  # TC-11
  @TC-11 @Negative
  Scenario: Block adding FX instruments to Bullion-Only DF
    Given User is on Document Framework Page
    And Click on create New Document Framework button
    When User selects Allowed Currencies as "Bullion"
    And User clicks on Auth Scope Tab
    When User attempts to manually inject instrument "USD/EUR" into Authorization Scope
    And User clicks on Next button
    Then User verifies the error message "Instrument does not adhere to allowed currencies"

  # TC-12
  @TC-12
  Scenario: 4 Ways Copy - Verify Allowed Currencies Field is Locked
    When user will select value for Document Status filter value
      | Column Name     | value |
      | Document Status | Draft |
    And User checks if Document already exists
    Then User validates the Copy icon and clicks on it
    Then User select acting as
      | Acting As |
      | PB        |
    Then User verifies that the Allowed Currencies field is completely locked and read-only

  # TC-13
  @TC-13 @Regression
  Scenario: Document (DN) Copy - Verify Allowed Currencies Field remains Locked
    When user will select value for Document Status filter value
      | Column Name     | value |
      | Document Status | Draft |
    And User checks if Document already exists
    Then User validates the Copy icon and clicks on it
    Then User select acting as in DF DN Screen
      | Acting As |
      | PB        |
    Then User verifies that the Allowed Currencies field is completely locked and read-only

  # TC-14
  @TC-14
  Scenario: Document Framework (DF) Copy - Verify Allowed Currencies Field Locked
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      | Column Name | value |
      | Lifecycle status | Draft |
    And User validates the Copy icon and clicks on it
    Then User verifies that the Allowed Currencies field is completely locked and read-only

  # TC-15
  @TC-15 @Migration
  Scenario: Migration - Verify Existing Agreements Load with Correct Allowed Currencies
    When user will select value for Document Status filter value
      | Column Name     | value |
      | Document Status | Active|
    Then User clicks on edit icon
    And User verifies that legacy agreements load with Allowed Currencies set to "Both"

  # TC-16
  @TC-16 @Migration
  Scenario: Migration - Post-migration Agreement Modification and Scope Checks
    When user will select value for Document Status filter value
      | Column Name     | value |
      | Document Status | Active|
    Then User clicks on edit icon
    And User verifies that legacy agreements load with Allowed Currencies set to "Both"
    And User clicks on Auth Scope Tab
    And User verifies that editing migrated agreement restricts adding "Bullion" instruments
