@DocumentFramework @Regression
@Notification

Feature: Validate clicking on Restriction Version ID on Restriction listing screen should display correct Data

@TC=6573 @TC=6575
Scenario: Validate if restriction is created and in Draft state then the in app notification is send
  Given User is on Document Framework Page
  And Click on create New Document Framework button
  And validate the document type value as DN
  Then User select acting as
    | Acting As |
    | PB        |
  And User select the LEIs
    | Prime Broker 1   |  OSTTRA               |
    | EB 1             |  3243575 CANADA INC.   |
  Then User clicks on Next button
  And Click on notification bell icon
  Then User is able to check the notification for new draft DF
  And Click on notification bell icon
  And User clicks on enforcement rules tab
  And User select rules in Enforcement rule
  And User Final Preview & Submit the Document
  And Click on notification bell icon
  Then User is able to check the notification for approved DF

  @TC=6578 @TC=6577 @TC=6578
  Scenario: Validate if restriction is edited/terminated then the in app notification is send
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name   |value                |
      |PB Name       |Osttra               |
      |EB Name       |3243575 CANADA INC.  |
    And user clicks on Document Edit icon
    And User will select acting as for edit document
      |acting as|
      |Osttra|
    And User will click on Submit Button
    Then Click on notification bell icon
    And User is able to check the notification for edited DF
    And validate that No notification is sent for expired DF

  Scenario: Resetting the above data
      Given User is on Document Framework Page
      And user will select Column Values on Document Framework screen
        |Column Name   |value                |
        |PB Name       |Osttra               |
        |EB Name       |3243575 CANADA INC.  |
      And User will click on delete icon from action column for the document