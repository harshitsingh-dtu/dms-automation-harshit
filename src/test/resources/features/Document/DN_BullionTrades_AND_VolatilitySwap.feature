@Regression
@DN_BullionTrades_AND_VolatilitySwap

Feature: Validating Bullion Trades & Volatility Swap (Dataset is getting created by MR - DF to DocCreation)

  @TC=6257
  Scenario: Validate Bullion products can be specified separately when creating a DN or 4 Ways agreement.
    Given User is on the all document screen
    And User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name    |
      | PB-1 Legal Entity Name  |
      | Client-1 Legal Entity Name   |
      | EB-1 Legal Entity Name     |
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA               |
      |EB-1 Legal Entity Name        |CITIGROUP INC.       |
      |Client-1 Legal Entity Name    |CITIGROUP INC.       |
    Then User clicks on edit icon
    Then User validates the document version ID on Edit screen
      |Document Version ID|
      | DN-|
    And User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family to the Auth Scope
      | Asset Class | Product Family |
      | FX          | Bullion |
    Then User validates there should be 3 products in Bullion Family
    Then User validate the list of currencies for bullion
    Then User clicks on Currencies-Pair and validates the values

  @TC=6258 @TC=6249 @TC=6250 @TC=6251 @TC=6258 @TC=6232
  Scenario: Validate preview/view as pdf of Bullion products & currency/currency pair for DN or 4 Ways doc type.
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA               |
      |EB-1 Legal Entity Name        |CITIGROUP INC.       |
      |Client-1 Legal Entity Name    |CITIGROUP INC.       |
    Then User clicks on edit icon
    Then User validates the document version ID on Edit screen
      |Document Version ID|
      | DN-|
    And User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Bullion | Bullion Exotic Options  |
    And User adds bullion Currencies
    * User will input Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    And User clicks on Add Auth Line
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Bullion | Bullion Vanilla Options  |
    And User adds bullion Currencies-pair
    * User will input Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    And User clicks on Add Auth Line
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Volatility | Volatility Swap |
    And User adds Currencies
    * User will input Auth Tenor value
      | Auth Value |
      | 5          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    And User clicks on Add Auth Line
    And User clicks on Next button
    And User clicks on Preview & Submit tab
    And User clicks on Auth Scope Tab in Final Preview
    And User validates the BullionTrade and Volatility Swap in Preview
    And User clicks on view as PDF button
    And User validates the BullionTrade and Volatility Swap in view as PDF

  @TC=6252 @TC=6253
  Scenario: Validate query builder for volatility Swap for DN
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the unique query name on Add Edit screen
      |query name|
      |Automation_Regression|
    And User clicks on Add query block
    And User performs multiple Add query block
      |field                  |operator|value           |condition|
      |Product Family         |=       |Volatility      |AND|
      |Document Type          |=       |DN              |AND|
      |PB-1 Legal Entity Name |=       |OSTTRA          |AND|
      |EB-1 Legal Entity Name |=       |CITIGROUP INC.  |And|
      |Client-1 Legal Entity Name |=       |CITIGROUP INC.  |null|
    Then User clicks on Apply
    Then User validates the DN document on listing screen
    Then User clicks on Preview of DF
    And User validates the BullionTrade and Volatility Swap in view as PDF

  @TC=6259
  Scenario: Validate query builder for Bullion products & currency/currency pair for DN
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the unique query name on Add Edit screen
      |query name|
      |Automation_Regression|
    And User clicks on Add query block
    And User performs multiple Add query block
      |field                  |operator|value           |condition|
      |Currency Pair          |=       |EUR-XAU         |AND|
      |Document Type          |=       |DN              |AND|
      |PB-1 Legal Entity Name |=       |OSTTRA          |AND|
      |EB-1 Legal Entity Name |=       |CITIGROUP INC.  |And|
      |Client-1 Legal Entity Name |=       |CITIGROUP INC.  |null|
    Then User clicks on Apply
    Then User validates the DN document on listing screen
    Then User clicks on Preview of DF
    And User validates the BullionTrade and Volatility Swap in view as PDF

  @TC=6259
  Scenario: Validate query builder for Bullion products & currency/currency pair for DN
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the unique query name on Add Edit screen
      |query name|
      |Automation_Regression|
    And User clicks on Add query block
    And User performs multiple Add query block
      |field                  |operator|value           |condition|
      |Currency Pair          |=       |EUR-XAU         |AND|
      |Document Type          |=       |DN              |AND|
      |PB-1 Legal Entity Name |=       |OSTTRA          |AND|
      |EB-1 Legal Entity Name |=       |CITIGROUP INC.  |And|
      |Client-1 Legal Entity Name |=       |CITIGROUP INC.  |null|
    Then User clicks on Apply
    Then User validates the DN document on listing screen
    Then User clicks on Preview of DF
    And User validates the BullionTrade and Volatility Swap in view as PDF

  @TC-6260 @TC=6207 @TC=6235
  Scenario: Verify Advance Filter screen
    Given User is on the all document screen
    And User will click on Apply More Filters
    And User will be redirected to Advance Filters Screen
    Then User enters Auth Scope values in Advance filters
    |Product Family|Product                 |Tenor Value|Tenor |
    |Bullion       |Bullion Exotic Options  |3          |Years |
    |Bullion       |Bullion Vanilla Options |3          |Years |
    Then User clicks on Currencies-Pair and enter currency pair in the filter
    |Currency Pair|
    |EUR-XAU|
    Then Click on Apply Filters
    Then User clicks on Preview of DF
    And User validates the BullionTrade and Volatility Swap in view as PDF

  @TC-6285
  Scenario:Validate Auth scope when editing the draft document in Dashboard.
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA               |
      |EB-1 Legal Entity Name        |CITIGROUP INC.       |
      |Client-1 Legal Entity Name    |CITIGROUP INC.       |
    Then User clicks on edit icon
    Then User validates the document version ID on Edit screen
      |Document Version ID|
      | DN-|
    And User clicks on Auth Scope Tab
    And User deletes the lines created
    And User clicks on Save As Draft button
    And User validates No Auth Lines are there