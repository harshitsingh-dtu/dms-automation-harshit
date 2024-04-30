@smoke @querybuildercolumn
@dmsphase1
@document_type=4-way
Feature: Workflow for Query Builder Columns Selection

  Scenario: User is able to validate the Column Selection in Query Builder
    Given User is on Document Page
    When User is able to select Columns Selections
    Then User Enter the required column to be selected
      | Column Text     |
      | Document action |
    And User verifies the same column in the document screen
      | Column Text     |
      | Document Action |