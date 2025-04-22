@DF_DNIntegration @Regression
@US=DMGS-3312

Feature: Impact on DN When DF is in-approval/Approved/Rejected/Expired state

  @TC=6627 @TC=6793 @TC=6794 @TC=6579 @TC=6581 @TC=6595
  Scenario: User creates a DN DocumentFramework and associate DN to it
    Given User is on Document Framework Page
    Then User creates a document framework through API
      |Payload path|
      |src/test/java/resources/DF_Creation_02.json|
    Then User adds immediate enforcement rules via API for DN Document or Document Framework
    Then User adds General Terms via API for DN Document Framework
    Then User adds LimitScope via API for Document or Document Framework
    And user will select Column Values on Document Framework screen
      |Column Name   |value       |
      |PB Name       |Osttra      |
      |EB Name       |Osttra      |
    Then User clicks on edit icon
    And User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Volatility | Volatility Swap |
    And Click on + Add currencies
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
    Then User clicks on Next button
    And User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    And user will select Column Values on Document Framework screen
      |Column Name   |value        |
      |PB Name       |Osttra       |
      |EB Name       |Osttra       |
    Then User will click on reject icon
    Then User validates the rejection reason pop-up
    And User enters the Rejection reason
      |Rejection Reason|
      | Rejected for Sanity TestCase|
    And User clicks on Reject button and validates the DF screen
    Then User validates the Rejection reason in the preview on DF listing screen
    And Validate the LifeCycle status of DF
      |Status|
      |REJECTED|
    And User clicks on close button
    And User refreshes the browser
    And Click on notification bell icon
    Then Check if User will be able to see notification for Rejecting the document
