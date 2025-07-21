@EDN_Copy_Delete @Regression
@US=DMGS-3206 @US=DMGS-2818

Feature: Validate Client is removed from DN edits

  @TC=7107
  Scenario: Validate that while creating DN document, in acting as only PB & EB is visible and client is removed
    Given User will go to Document screen
    Then User clicks on Create New Document
    Then User clicks on Acting as DropDown
    And User Validates Client is not displayed in DropDown

  @TC=7108 @TC=7111
  Scenario: Validate that while editing enforced DN document, in acting as client is removed
    Given User will go to Document screen
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name    |
      | PB-1 Legal Entity Name  |
      | Client-1 Legal Entity Name   |
      | EB-1 Legal Entity Name     |
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |EB-1 Legal Entity Name        |CITIGROUP INC.       |
      |Client-1 Legal Entity Name    |3G Fund, L.P.        |
      |Lifecycle status              |Enforced             |
    Then User clicks on edit icon
    And User will clear Selecting As filter
    Then User select acting as
      | Acting As |
      | Client    |
    Then Validate No options should be displayed
    Then User clicks on Cancel button
    Then User clicks on Terminate button
    And User will clear Selecting As filter
    Then User select acting as
      | Acting As |
      | Client    |
    Then Validate No options should be displayed

  @TC=7110
  Scenario: Validate that while editing enforced DN document, in acting as client is removed
    Given User will go to Document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                                 |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |EB-1 Legal Entity Name        |ACE URBAN RACE PRIVATE LIMITED        |
      |Client-1 Legal Entity Name    |ACE URBAN RACE PRIVATE LIMITED        |
      |Lifecycle status              |In-approval                           |
    Then click on Approve button
    And User will clear Selecting As filter
    Then User select acting as
      | Acting As |
      | Client    |
    Then Validate No options should be displayed
    Then User clicks on Cancel button

  @TC=7109
  Scenario: Validate that while editing enforced DN document, in acting as client is removed
    Given User will go to Document screen
    Then User clicks on BulkAction button
    Then User clicks on editButton for BulkEdit
    Then User will select doc type for edit
      | Doc Type |
      | DN       |
    Then User will select acting as LEIs for edit
      | Acting as      |
      |Client          |
    Then Validate No options should be displayed
    Then User clicks on Cancel button