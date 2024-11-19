@DocumentFramework @Regression
@Validate_AuthScope_LimitScope

Feature: Validate Auth Scope Tab and Limit Scope tabs Document Framework

@TC=6270 @TC=6273 @TC=6274 @TC=6275 @TC-6276 @TC-6278 @TC-6279 @TC-6280 @TC-6281 @TC-6282
  Scenario: Validate Auth Scope Tab on Document Framework
    Given User is on Document Framework Page
    And Click on create New Document Framework button
    Then User select acting as
      | Acting As |
      | PB        |
    And User select the LEIs
      | Prime Broker 1   |  OSTTRA               |
      | EB 1             |  1355 STORM PARKWAY LLC   |
    Then User clicks on Next button
    Then User clicks on Auth Scope Tab
    * User will input Auth Tenor value
      | Auth Value |
      | PPPP       |
    Then User validate Non-Zero Value notification is displayed
    Then User Add Asset Class, Product Family, Product to the Auth Scope
    | Asset Class | Product Family | Product |
    | FX          | Bullion | Bullion Vanilla Options  |
    And User adds bullion Currencies
  * User will input Auth Tenor value
    | Auth Value |
    | 3          |
  * User will select tenor in Auth Tenor
    | Auth Tenor |
    | Years      |
  And User clicks on Add Auth Line
  And User clicks on edit icon in Auth line
  And User clicks on Currencies-Pair and enter currency pair in the filter
    |Currency Pair|
    |EUR-XAU|
  And User will click on Submit Button
  And User clicks on Save As Draft button
  And User clicks on copy icon for auth scope
  And User clicks on Reset Current Changes button
  And User deletes the Auth lines created
  And User validates No Auth Lines are there
  And User clicks on Next button
  And User validates Limit Scope is visible
  And Verify and click back button
  And User validates Auth Scope is visible
  And User clicks on Cancel button
  And User validates the renaming to showing all DF on listing screen