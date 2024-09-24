@regression
@revisedmenu
@document_type=4-way


Feature: Validate Revised side menu

  @TC-2665,@TC-2666
  Scenario: Verify User is able see osttra details in bottom of menu
    Given User has logged in using the credentials
    When  User clicks on Menu bar on Dashboard
    Then  Validate osttra details in bottom

  @TC-2667 @TC-2668
  Scenario: Verify the dashboard in side menu
    Given User has logged in using the credentials
    When  User clicks on Menu bar on Dashboard
    And  Validate the dashboard
    Then Validate Env details beside X icon

  @TC-2673,@TC-2675,@TC-2675,@TC-2676
  Scenario: Validate the Header banner
    Given User validates the App logo
    When User validates the Messages in header section
    And User validates the User Details in header section
    Then User validates the Help in header section
