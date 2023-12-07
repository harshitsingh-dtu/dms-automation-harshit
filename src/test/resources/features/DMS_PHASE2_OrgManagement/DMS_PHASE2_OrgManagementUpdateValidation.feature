#@smoke
  @DMS_PHASE2
Feature: Validation of Org Management phase 2 Update screen details
  Background: User is able to reach update screen details
    Given User is on the organization update screen
      |listing screen search lei|
      |JPMORGAN CHASE & CO.|

    Scenario: Validation of doc type filter on organisation management Update screen
      Then Below the Organisation information section, Doc type Filter should be visible

  Scenario: Validation of doc type column on organisation management Update screen
    Then In the LEI Org type status table, Doc type column should be visible

    Scenario: Verify doc type filter functionality
      Given Below the Organisation information section, Doc type Filter should be visible
      Then corresponding results are visible when User will select doc type filter on organisation management Update screen
      |doc type|
      |DN|

  Scenario: Verify the LEI Org type status functionality when changed to All Lite
    Given In the LEI Org type status table, for the LEI Org type status mapping as Online/Lite, There will be 3 states Lite, Neutral and Online.
    When Click on the Lite Tab in the LEI Org type status table
    Then A confirmation pop-up will appear
    And When clicked Yes, all the LEIs will be set as Lite
    And induvial clicks will be disabled for the Org type for all the LEIs

  Scenario: Verify the LEI Org type status functionality when changed to All Online
    Given In the LEI Org type status table, for the LEI Org type status mapping as Online/Lite, There will be states Lite, Neutral and Online.
    When Click on the Online Tab in the LEI Org type status table
    Then All the LEIs will be set as Online
    And induvial clicks will be disabled for the Org type for all the LEIs

    Scenario: Verify the side window LEI Org type status functionality for LEIs
      When In the LEI Org type status table, Click on the LEI name
      |LEI Name|
      |        |
      Then A side window will open
      And LEI ID and Legal Entity name of the LEI opened should be visible
      And A table with columns Doc type and Org type status corresponding to that Doc type should be visible
      And all the org type status is divided into states Lite, Online, Neutral functioning same as update screen should be visible
      And Cancel Button should be visible
      And Submit button should be visible
      And a cross at the very left top corner for closing the side window should be visible

  Scenario: Verify the LEI Org type status functionality for the LEI Org type - Doc type mapping All Lite
    When In the LEI Org type status table, Click on the LEI name
      |LEI Name|
      |        |
    Then A side window will open
    When Click on the Lite Tab in the LEI Org type status table
    Then A confirmation pop-up will appear
    And When clicked Yes, all the LEIs will be set as Lite
    And induvial clicks will be disabled for the Org type for all the LEIs

  Scenario: Verify the LEI Org type status functionality for the LEI Org type - Doc type mapping All Online
    When In the LEI Org type status table, Click on the LEI name
      |LEI Name|
      |        |
    Then A side window will open
    When Click on the Online Tab in the LEI Org type status table
    Then All the LEIs will be set as Online
    And induvial clicks will be disabled for the Org type for all the LEIs