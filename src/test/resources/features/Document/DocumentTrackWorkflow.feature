@376 @698 @809
Feature: Workflow for Track Document

  @smoke
  Scenario: User is able to track a Document
    Given User will go to Document screen
    Then User will search by scrolling for document to be track
    Then User will be click on track icon from track status column for the document
    And User is able to verify the current status of the document