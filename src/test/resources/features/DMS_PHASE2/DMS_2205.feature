@smoke
@regression
@document_type=4-way
@document_type=3-way

Feature: DMS-2205 USP Rider section should be available in the pdf version of the document

  @TC-2598
  Scenario: Verify Download button is visible on Document listing screen
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Enforced|
    And Search document version id to check download button visibility
    Then Download button should be visible under action column