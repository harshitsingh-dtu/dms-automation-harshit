@DMS-376 @DMS-698 @DMS-809 @Document
@smoke
Feature: Workflow for Delete Document


  Scenario: User is able to delete a Document
    Given User will go to Document screen
    And User will search the document to be deleted
      | Document Version ID |
      |4W-155254-A-007|
    Then User will be click on delete icon from action column for the document
    And User is able to verify the status of document after deleting
      | Document Version ID |
      |4W-479708-A-001|