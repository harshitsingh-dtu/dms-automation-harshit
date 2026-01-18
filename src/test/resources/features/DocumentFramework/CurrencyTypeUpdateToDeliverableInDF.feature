@AuthScopeCurrenciesUpdate @Regression @US=DMGS-7309

Feature: Validate the currency type of JPY and USD are deliverable or not

  @TC=01  @TC=04
  Scenario: User is able to validate JPY and USD have a currency type as Deliverable
    Given User is on Document Framework Page
    And Click on create New Document Framework button
    Then User select acting as
      | Acting As |
      | PB        |
    And User select the LEIs
      | Prime Broker 1 | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | EB 1           | Koudenburg B.V.                       |
    Then User clicks on Next button
    Then User clicks on enforcement rules tab for DF
    And User validates the enforcement screen
    And User will select Enforcement rule for new document for amendment and for termination
      | For new document | For amendment |
      | Immediate        | Immediate     |
    And User clicks on Save As Draft button
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Cash           | Future  |
    And Click on + Add currencies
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
    And click on the submit button on pop up screen
    And User enables Tenor
    * User will input Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    Then User clicks on Add Auth Line
    Then User clicks on Next button
    Then User will input Calculation Type
      | Calculation Type |
      | DSL              |
    * User will input Netting Type
      | Netting Type        |
      | Gross excluding USD |
    And User enter Bullion Trades in Limit Scope
      | Include Metals |
    Then User will input Delta
      | Delta |
      | No    |
    Then User will input Product family
      | Product Family |
      | Cash           |
    * User will input Exclude CLS from calculation
      | Exclude CLS |
      | No          |
    Then User clicks on Add Limit button
    And User clicks on Save As Draft button
    Then User clicks on Preview & Submit tab
    Then User clicks on submit for approval button
    And user will select Column Values on Document Framework screen
      | Column Name | value                                 |
      | PB Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | EB Name     | Koudenburg B.V.                       |
    Then User clicks on Preview of DF
    And User validates Auth Scope Data in view as PDF for Deliverable currencies
      | Deliverable |
      | JPY         |
      | USD         |
    And User clicks on close button