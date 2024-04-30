@PRF @document_type=4-way
@RevisedMenu_DMS-1753
@AboutOsttra_DMS-1759

Feature: Validate Revised side menu
  Scenario: Verify User is able see osttra details in bottom of menu
    Given User has logged in using the credentials
    When  User clicks on Menu bar on Dashboard
    Then  Validate osttra details in bottom

  Scenario: Verify renaming of dashboard of overview
    Given User has logged in using the credentials
    When  User clicks on Menu bar on Dashboard
    Then  Validate renaming of dashboard to overview

  Scenario: Verify about osttra option under help section
    Given User has logged in using the credentials
    When User click on help dropdown
    Then  Validate about osttra option

  Scenario: Verify about osttra page
    Given User has logged in using the credentials
    When User is on about osttra page
    Then  Validate about osttra page