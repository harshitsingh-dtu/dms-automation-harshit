@DocumentFramework @Regression
@CreateNewDF

Feature: Workflow for Create,Edit,Delete Document FrameWork

  @TC=6599 @TC=6574 @TC=6576 @TC=6599 @TC6602
  Scenario: User creates a DN DocumentFramework and approves it
    Given User is on Document Framework Page
    Then User creates a document framework through API
      |Payload path|
      |src/test/java/resources/DF_Creation.json|
    Then User adds immediate enforcement rules via API for DN Document or Document Framework
    Then User adds General Terms via API for DN Document Framework
    Then User adds LimitScope via API for Document or Document Framework
    And user will select Column Values on Document Framework screen
      |Column Name   |value             |
      |PB Name       |Osttra            |
      |EB Name       |A1 Fund SPC       |
    Then User clicks on edit icon
    Then User will use drag and drop PB1 to approval Seq 1 in DF
    Then User clicks on Next button
    And User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Volatility | Volatility Swap |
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
      |Column Name   |value                |
      |PB Name       |Osttra               |
      |EB Name       |A1 Fund SPC      |
    Then User approves the document
    Then User validates the Document Framework status as approved
    And User is able to see the Terminate button
    Then User clicks on the download button
    Then User validates the file is downloaded
    And User clicks on Terminate button
    And Click on Yes button of popup
    And User will click on delete icon from action column for the document
#    And User deletes the document created through API
    Then Click on notification bell icon
    And User is able to check the notification for terminated DF
    Then User is able to check the notification for approved DF
    Then User will check the notification for in approval DF

