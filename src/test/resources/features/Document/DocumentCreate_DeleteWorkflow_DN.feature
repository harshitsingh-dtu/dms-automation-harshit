@DocumentCreate_DeleteWorkflow_DN @Regression
@document_type=DN @US=DMGS-3206
Feature: Workflow for Delete Document

  @TC=6827 @TC=6228 @TC=6830 @TC=2688 @TC=6815
  Scenario: User creates a Document & validate created on(Local time) and created on (UTC time) filters
    Given User will go to Document screen
    When User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name    |
      | Created On (Local Time)  |
      | Created On (UTC Time)    |
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | DN            | PB        |
    And User select the LEIs
      |Prime Broker 1   |OSTTRA               |
      |EB 1             |3G Fund, L.P.        |
      |Client 1         |Osttra India Pvt Ltd     |
    Then User clicks on Next button
    And User is able to see approval workflow tab
    And User clicks on General Terms Tab
    And User verifies Physically Settled Bullion is displayed
    And User clicks on Cancel button
    Then User applies filter of the current date for CreatedOn Local Time
    And user will select Column Values on Document listing screen
      |Column Name                   |value             |
      |PB-1 Legal Entity Name        |OSTTRA            |
      |EB-1 Legal Entity Name        |3G Fund, L.P.     |
      |Client-1 Legal Entity Name    |Osttra India Pvt Ltd|
    And user validates the document is created
    Then User applies filter of the current date for CreatedOn UTC Time
    And user will select Column Values on Document listing screen
      |Column Name                   |value             |
      |PB-1 Legal Entity Name        |OSTTRA            |
      |EB-1 Legal Entity Name        |3G Fund, L.P.     |
      |Client-1 Legal Entity Name    |Osttra India Pvt Ltd|
    And user validates the document is created

  @TC=6831 @TC=6832 @TC=6833 @TC=6834
  Scenario: User creates an Add/Edit Query for CreatedOn Local & UTC Time
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the unique query name on Add Edit screen
      |query name|
      |Automation_Query_test|
    And User clicks on Add query block
    And User selects the field operator and value
      |field                    |operator|value        |
      |Created On (Local Time)  |=       |Current Date |
      |Created On (UTC Time)    |=       |Current Date |
      |Document Status  |=       |Draft |
    Then User clicks on Apply
    And validates query is applied successfully
    And user validates the document is created

@ResetData
    Scenario: User is deleted the document
      Given User will go to Document screen
      And user will select Column Values on Document listing screen
        |Column Name                   |value                      |
        |PB-1 Legal Entity Name        |OSTTRA                     |
        |EB-1 Legal Entity Name        |3G Fund, L.P.              |
        |Client-1 Legal Entity Name    |Osttra India Pvt Ltd       |
      And User will click on delete icon from action column for the document
      Then User validates the message
            |Document is deleted|

  @Sanity
  Scenario: Validate delete functionality for DF
    Given User is on Document Framework Page
    And Click on create New Document Framework button
    And validate the document type value as DN
    Then User select acting as
      | Acting As |
      | PB        |
    And User select the LEIs
      |Prime Broker 1      |Osttra  |
      |EB 1       |Enbridge Supplemental Pension Plan  |
    Then User clicks on Next button
    Then User clicks on Cancel button
    And user will select Column Values on Document Framework screen
      |Column Name   |value     |
      |PB Name       |Osttra           |
      |EB Name       |Enbridge Supplemental Pension Plan        |
    And User click on delete button
    Then User validates the message
      |Document is deleted|

    @Sanity
    Scenario: Validate delete functionality for DN
    Given User will go to Document screen
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | DN            | PB        |
    And User select the LEIs
      |Prime Broker 1   |OSTTRA               |
      |EB 1             |3G Fund, L.P.        |
      |Client 1         |Enbridge Supplemental Pension Plan  |
    Then User clicks on Next button
    And User is able to see approval workflow tab
    And User clicks on Cancel button
      When User clicks on Column Selection button
      And User will search for column, selects it if not already selected and validates the same on Document listing screen
        | Column Name    |
        | PB-1 Legal Entity Name  |
        | Client-1 Legal Entity Name   |
        |   EB-1 Legal Entity Name|
    And user will select Column Values on Document listing screen
      |Column Name                   |value             |
      |PB-1 Legal Entity Name        |OSTTRA            |
      |EB-1 Legal Entity Name        |3G Fund, L.P.     |
      |Client-1 Legal Entity Name    |Enbridge Supplemental Pension Plan|
      And User click on delete button
      Then User validates the message
        |Document is deleted|

