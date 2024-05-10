@smoke
@regression
@document_type=4-way
@document_type=3-way
@half2
Feature: DMS-2205 USP Rider section should be available in the pdf version of the document

  @TC-2381
  Scenario: For any Document Action Verify USP rider data is consistent in pdf version and USP Rider tab of preview and Submit section
    Given User is on the all document screen
    When User will select USP Rider status on document listing screen
      |USP Status|
      |Up To Date|
    And User will click on Edit icon
    And User will click on preview and submit tab
    Then User will click on USP Rider tab under preview and submit section
    And Validate content of USP Rider tab under preview and submit section and pdf version should match

  @TC-2380 @TC-2606
  Scenario: For any Document Action Verify USP rider data is consistent in pdf version and USP Rider tab
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Draft|
    And User will select USP Rider status on document listing screen
      |USP Status|
      |Up To Date|
    And User will click on Edit icon
    And User will click on USP Rider tab and click on accordion button then date picker should be visible
    And Validate content of USP Rider tab and pdf version should match

  @TC-2598
  Scenario: Verify Download button is visible on Document listing screen
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Enforced|
    And Search document version id to check download button visibility
    Then Download button should be visible under action column