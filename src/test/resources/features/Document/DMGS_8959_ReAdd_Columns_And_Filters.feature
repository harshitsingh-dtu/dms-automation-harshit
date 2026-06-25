@Regression @DMGS-8959
Feature: Re-add columns and filters showing emails and user identifiers (DMGS-8959)

  Background:
    Given User is on the Dashboard

  @TC-01
  Scenario: Validate that user is able to view the ‘Last Updated By’ column and the associated filter from the Document Framework report
    Given User is on Document Framework Page
    Then Validate User is on Document Framework Screen
    Then User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name     |
      | Last Updated By |
    And User verifies "Last Updated By" column is visible
    And User verifies "Last Updated By" filter is visible

  @TC-02 @TC-03
  Scenario: Validate that user is able to view or add the ‘Last Updated By’ column and the associated filter from the Documents dashboard
    Given User will go to Document screen
    And Verifies the Documents Page
    Then User clicks on Column Selection button
    And Verify columns are visible
      | Last Updated By |
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name     |
      | Last Updated By |
    And User verifies "Last Updated By" column is visible
    And User verifies "Last Updated By" filter is visible
    When User applies filter on Document Screen
      | Column Name     | value                         |
      | Last Updated By | hsbc.test1@testsso.osttra.com |
    And User verifies data is populated in the "Last Updated By" column

  @TC-04
  Scenario: Validate that Last Updated By column is available in query filter
    Given User will go to Document screen
    And Verifies the Documents Page
    When User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the unique query name on Add Edit screen
      |query name|
      |Automation_Query|
    And User clicks on Add query block
    Then User verifies "Last Updated By" is available in query fields
    And User performs multiple Add query block
      |field            |operator|value                          | condition |
      |Document Status  |=       |Draft                          | AND       |
      |Last Updated By  |=       |hsbc.test1@testsso.osttra.com  | null      |
    Then User clicks on save and apply
    Then User validates the document status
      |status|
      |Draft |
    And User verifies "Last Updated By" column is visible
    And User verifies the retrieved records display the filtered email address in Last Updated By column

  @TC-05
  Scenario: Validate that Last Updated By column is available on bulk edit page
    Given User will go to Document screen
    Then User clicks on Bulk Action button
    Then User clicks on editButton for BulkEdit
    Then User will select doc type for edit
      | Doc Type |
      | 4 way    |
    Then User will select acting as LEIs for edit
      | Acting as               |
      | 254900SLCV8KI86BHL86    |
    And User will select action type for edit
      | Action type |
      | Edit Limit  |
    Then User clicks on Next button
    Then User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name     |
      | Last Updated By |
    Then User verifies "Last Updated By" column is visible

  @TC-06
  Scenario: Validate that user is able to view the ‘Requested by’ or 'Reviewed by' columns and the associated filters from the Approval Request report
    Given User is on the Approval Access Request screen
    Then User verifies "Requested by" column is visible on Approval Request report
    And User verifies "Reviewed by" column is visible on Approval Request report
    And User verifies "Select requester" filter is visible on Approval Request report
    And User verifies "Select reviewer" filter is visible on Approval Request report

  @TC-07
  Scenario: Validate that user is able to see or add the ‘Requested by’ or 'Reviewed by' columns and the associated filters from the Documents Access Request report
    Given User will Navigate to Document Access Request screen
    Then User verifies "Requested by" column is visible on Documents Access Request report
    And User verifies "Reviewed by" column is visible on Documents Access Request report
    And User verifies "Select requester" filter is visible on Documents Access Request report
    And User verifies "Select reviewer" filter is visible on Documents Access Request report

  @TC-08
  Scenario: Validate that user is able to view the ‘Last Updated By’ column and the associated filter from the Approval Agreements report
    Given User is on Approval Agreement Screen
    Then User verifies "Last Updated By" column is visible
    And User verifies "Last Updated By" filter is visible on Approval Agreements report

  @TC-09
  Scenario: Validate that user is able to view the ‘User’ column from the Approval Agreements History report
    Given User is on Approval Agreement Screen
    When User opens Approval Agreements History report
    Then User verifies "User" column is visible in history report