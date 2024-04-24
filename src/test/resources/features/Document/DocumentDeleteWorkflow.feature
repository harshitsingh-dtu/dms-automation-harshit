@DMS-376 @DMS-698 @DMS-809 @Document
@smoke
@dmsphase1 @document_type=4-way
Feature: Workflow for Delete Document

  Scenario: User is able to delete a Document
    Given User will go to Document screen
    And User will search the document to be deleted
      | Document Version ID |
      |4W-503570-A-001|
    Then User will be click on delete icon from action column for the document