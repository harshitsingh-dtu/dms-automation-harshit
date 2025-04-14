@DocumentFramework @Regression
@Notification

Feature: Validate clicking on Restriction Version ID on Restriction listing screen should display correct Data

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