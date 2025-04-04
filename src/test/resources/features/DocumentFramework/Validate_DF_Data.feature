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
  And User clicks on enforcement rules tab for DF
  And User select rules in Enforcement rule
  And User Final Preview & Submit the Document
  And User refreshes the browser
  And Click on notification bell icon
  Then User is able to check the notification for new draft DF
  Then User is able to check the notification for approved DF

  @TC=6601
  Scenario: Validate that terminate button should be NOT be visible for any other status than approved/inactive MA docs.
    Given User is on Document Framework Page
    Then user will select value for Document Status filter value
      |Document Status|
      |Terminated|
    Then Verify that No Terminate button is visible
    Then user will select value for Document Status filter value
      |Document Status|
      |Cancelled|
    Then Verify that No Terminate button is visible
    Then user will select value for Document Status filter value
      |Document Status|
      |Draft|
    Then Verify that No Terminate button is visible
    Then user will select value for Document Status filter value
      |Document Status|
      |In-approval|
    Then Verify that No Terminate button is visible
    Then user will select value for Document Status filter value
      |Document Status|
      |Expired|
    Then Verify that No Terminate button is visible