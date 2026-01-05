@AuthscopeCurrencies @Regression @Sanity @US=DMGS-7309

Feature: Validate the currency type of JPY and USD are deliverable or not

  @TC=01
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
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Cash           | Future  |
    And Click on + Add currencies
    And User will search for the currency and select them
      | currency list |
      | JPY           |
      | USD           |
    And User will validate whether the currency list values are deliverable
    And User clicks on Cancel button for popup
    And User clicks on Cancel button
    And user will select Column Values on Document Framework screen
      |Column Name   |value                                    |
      |PB Name       |OSTTRA INDIA SERVICES PRIVATE LIMITED    |
      |EB Name       |Koudenburg B.V.              |
    And User click on delete button
    Then User validates the Document approved message
      |Document is deleted|







