@DocumentDelete @Regression
@document_type=DN
Feature: Workflow for Delete Document

  @TC=2688 @TC=6815
  Scenario: User is able to delete a Document
    Given User will go to Document screen
    When User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name    |
      | PB-1 Legal Entity Name  |
      | Client-1 Legal Entity Name   |
      | EB-1 Legal Entity Name     |
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA               |
      |EB-1 Legal Entity Name        |CITIGROUP INC.       |
      |Client-1 Legal Entity Name    |CITIGROUP INC.       |
    And User will click on delete icon from action column for the document
    Then User clicks on Create New Document
    And User select the LEIs
      | Prime Broker 1   |  OSTTRA           |
      | EB 1             |  CITIGROUP INC.   |
      |Client 1          |CITIGROUP INC.     |
    Then User clicks on Next button
    And User is able to see approval workflow tab
    And User clicks on General Terms Tab
    And User verifies Physically Settled Bullion is displayed
    And User clicks on Cancel button
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA               |
      |EB-1 Legal Entity Name        |CITIGROUP INC.       |
      |Client-1 Legal Entity Name    |CITIGROUP INC.       |
    And user validates the document is created

    @US=DMGS-4499
Scenario: User is able to delete a Document
  Given User will go to Document screen
  When User clicks on Column Selection button
  And user will select Column Values on Document listing screen
    |Column Name                   |value                |
    |PB-1 Legal Entity Name        |OSTTRA               |
    |EB-1 Legal Entity Name        |CITIGROUP INC.       |
    |Client-1 Legal Entity Name    |CITIGROUP INC.       |