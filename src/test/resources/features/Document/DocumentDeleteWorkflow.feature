@376 @698 @809
Feature: Workflow for Delete Document

  @smoke
  Scenario: User is able to delete a Document
    Given User will go to Document screen
    And User will search by scrolling for document to be deleted
    Then User will be click on delete icon from action column for the document
    And User is able to verify the status of document after deleting