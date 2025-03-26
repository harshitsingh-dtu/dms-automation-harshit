@Regression @DocumentListingScreen
Feature: Workflow for Basic filtering of Document page

  @TC=215
  Scenario: Verify document listing page
    Given User is on Document Page
    And User can see all the default columns in the document listing screen
    Then User validates the document status
      |status|
      |Draft |
    Then User is able to see the Compare button
    And User is able to see the Edit button
    And User is able to see the Delete button
    Then User validates the document status
      |status|
      |Enforced |
    Then User is able to see the Edit button
    And User is able to see the Terminate button
    And User is able to see the Download button
    And User is able to see the Copy button
    Then User validates the document status
      |status|
      |Expired |
    Then User is able to see the Compare button
    And Verify that No Terminate button is visible
    Then User validates the document status
      |status|
      |Terminated |
    And User is able to see the Delete button
    Then User validates the document status
      |status|
      |Rejected |
    Then User is able to see the Compare button

  @TC=86 @TC=95 @TC=87
  Scenario: verify track status is enabled, window pop-up & closed
    Given User is on Document Page
    And User can see the track button on the document screen
    And User will click on Track button on the document screen
    And User will be redirected to the track screen
    Then User clicks on close button
    And User can see the track button on the document screen
