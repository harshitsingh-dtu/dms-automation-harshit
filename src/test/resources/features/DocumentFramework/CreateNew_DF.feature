@DocumentFramework @Regression
@Sanity

Feature: Workflow for Create,Approve,Terminare of Document FrameWork

  @TC-6599 @TC-6612 @TC-6613
Scenario: User creates a DN DocumentFramework and enforce it
    Given User is on Document Framework Page
    Then User creates a document framework through API
      |Payload path|
      |src/test/java/resources/DF_Creation.json|
    Then User adds immediate enforcement rules via API for DN Document or Document Framework
    Then User adds General Terms via API for DN Document Framework
    Then User adds LimitScope via API for Document or Document Framework
    And user will select Column Values on Document Framework screen
      |Column Name   |value                |
      |PB Name       |Osttra               |
      |EB Name       |CITIGROUP INC.       |
    Then User clicks on edit icon
    Then User will use drag and drop option required for approval sequence in DF
    Then User clicks on Next button
    And User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    And user will select Column Values on Document Framework screen
      |Column Name   |value                |
      |PB Name       |Osttra               |
      |EB Name       |CITIGROUP INC.       |
    Then User approves the document
    Then User validates the Document Framework status as approved
    And User is able to see the Terminate button
    Then User clicks on the download button
    Then User validates the file is downloaded
