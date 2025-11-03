@PRF @document_type=4-way
@RevisedMenu_DMS-1753
@AboutOsttra_DMS-1759

Feature: Validate Revised side menu
  Scenario: Verify User is able see osttra details in bottom of menu
    Given User is on the all document screen
    When  User clicks on Menu bar on Dashboard
    Then  Validate osttra details in bottom

  Scenario: Verify the dashboard in side menu
    Given User is on the all document screen
    When  User clicks on Menu bar on Dashboard
    Then  Validate the dashboard

  Scenario: Verify about osttra option under help section
    Given User is on the all document screen
    When User click on help dropdown
    Then  Validate about osttra option

  Scenario: Verify about osttra page
    Given User is on the all document screen
    When User is on about osttra page
    Then  Validate about osttra page