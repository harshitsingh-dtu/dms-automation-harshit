@DocumentFramework @Regression
  @GeneralTermsValidation

Feature: Workflow for Create,Edit,Delete Document FrameWork (Uses MR @DraftDF)

@TC=6582 @TC=6583 @TC=6584 @TC=6585 @TC=6586 @TC=6587 @TC=6588 @TC=6589 @TC=6590 @TC=6591
  Scenario: Validating General Terms date in DF
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name   |value                |
      |PB Name       |Osttra               |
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
      |PB Name       |Osttra               |
      |EB Name       |ABC ARBITRAGE |
    And user clicks on Document Edit icon
    Then User clicks on Preview & Submit tab
    Then User clicks on General Terms Tab Preview tab
    Then User validates the Dates in preview screen
    And User clicks on view as PDF button
    Then User validates the Dates in Preview in DF in view as PDF