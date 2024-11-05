@DocumentFramework @Regression
@RejectionReason

Feature: Reject Document FrameWork with Rejection reason and validate same

  @Sanity @TC=6627 @TC=6793 @TC=6794 @TC=6579 @TC=6581
  Scenario: User creates a DN DocumentFramework and reject it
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
    Then User will use drag and drop PB1 to approval Seq 1 in DF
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
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for Rejecting the document
    Then User validates the Rejection reason in the preview on DF listing screen
    And Validate the LifeCycle status of DF
      |Status|
      |Rejected|

  @TC=6790
Scenario: Validate that user is able to capture the rejection reason in General terms(without data) when rejecting a DF
    Given User is on Document Framework Page
    Then User creates a document framework through API
      |Payload path|
      |src/test/java/resources/DF_Creation_02.json|
    Then User adds immediate enforcement rules via API for DN Document or Document Framework
    And user will select Column Values on Document Framework screen
      |Column Name   |value       |
      |PB Name       |Osttra      |
      |EB Name       |Osttra      |
    Then User clicks on edit icon
    Then User will use drag and drop PB1 to approval Seq 1 in DF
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
    |Rejected|

  @TC=6791
  Scenario: Validate that user is able to reject a DF without Rejection reason
    Given User is on Document Framework Page
    Then User creates a document framework through API
      |Payload path|
      |src/test/java/resources/DF_Creation_02.json|
    Then User adds immediate enforcement rules via API for DN Document or Document Framework
    And user will select Column Values on Document Framework screen
      |Column Name   |value       |
      |PB Name       |Osttra      |
      |EB Name       |Osttra      |
    Then User clicks on edit icon
    Then User will use drag and drop PB1 to approval Seq 1 in DF
    Then User clicks on Next button
    And User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    And user will select Column Values on Document Framework screen
      |Column Name   |value        |
      |PB Name       |Osttra       |
      |EB Name       |Osttra       |
    Then User will click on reject icon
    Then User validates the rejection reason pop-up
    And User clicks on Reject button and validates the DF screen
    Then User validates that NO Rejection reason is displayed in the preview
    And Validate the LifeCycle status of DF
      |Status|
      |Rejected|
