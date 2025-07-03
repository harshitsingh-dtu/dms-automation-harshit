@DocumentFramework @Regression
@GeneralTermsValidation @US=DMGS-3213

Feature: Workflow for Create,Edit,Delete Document FrameWork (Uses MR @DraftDF)

@TC=6582 @TC=6583 @TC=6584 @TC=6585 @TC=6586 @TC=6587 @TC=6588 @TC=6589 @TC=6590 @TC=6591
  Scenario: Validating General Terms date in DF
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name   |value                |
      |PB Name       |OSTTRA INDIA SERVICES PRIVATE LIMITED               |
      |EB Name       |ABC ARBITRAGE  |
    And user clicks on Document Edit icon
    Then User clicks on Next button
    And User clicks on General Terms Tab
    Then User validates ISDA dates is visible and select random date
    Then User validates MasterAgreement dates is visible and select random date
    Then User clicks on Save As Draft button
    And validate General Terms saved successfully message is displayed
    Then User validates EMTA dates is visible and select random date
    Then User clicks on Reset Current Changes button
    Then User validates select date is visible
    Then User validates EMTA dates is visible and select random date
    And User clicks on Next button
    And validate General Terms saved successfully message is displayed
    And User validates Auth Scope is visible
    And Verify and click back button
    And Verify and click back button
    Then User validate enforcement rules screen is visible
    Then User clicks on Cancel button
    And Validate User is on Document Framework Screen

  @TC=6592 @TC=6593
  Scenario: Validating General Terms date in Preview & Submit screen of DF
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name   |value                |
      |PB Name       |OSTTRA INDIA SERVICES PRIVATE LIMITED               |
      |EB Name       |ABC ARBITRAGE |
    And user clicks on Document Edit icon
    Then User clicks on Preview & Submit tab
    Then User clicks on General Terms Tab Preview tab
    Then User validates the Dates in preview screen
    And User clicks on view as PDF button
    Then User validates the Dates in Preview in DF in view as PDF

  @TC=6970 @TC=6974
  Scenario: Validating user should see currencies respectively in Auth Scope - Deliverable & Non- Deliverable
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name   |value                |
      |PB Name       |OSTTRA INDIA SERVICES PRIVATE LIMITED               |
      |EB Name       |ABC ARBITRAGE |
    And user clicks on Document Edit icon
    And User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Volatility | Variance Swap |
    And Click on + Add currencies
    And User validates the Deliverable, Non-Deliverable are displayed
    And User searches for the currency group pair in AuthScope
      |Automation_OT_CurrencyPairGroup|
    And User searches for the currency group in AuthScope
      |Automation_OT_currencyGroup|
    And User will search for the currency and select them
      |currency list|
      |AED|
      |CLF|
      |COP|
      |CRC|
      |ISK|
    * User will input Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    And User clicks on Add Auth Line
