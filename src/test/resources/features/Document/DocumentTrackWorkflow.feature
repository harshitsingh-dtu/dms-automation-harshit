@DMS-376 @DMS-698 @DMS-809 @Document
Feature: Workflow for Track Document

  @smoke
  Scenario: User is able to track a Document
    Given User will go to Document screen
    Then User will search the document to be track
      | Document Version ID |
      | 4W-027502-A-001     |
    Then User will be click on track icon from track status column for the document
    And User is able to verify the current status of the document