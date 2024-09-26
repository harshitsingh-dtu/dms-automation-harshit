@DocumentDelete @Regression
@document_type=DN
Feature: Workflow for Delete Document

  @TC=2688
  Scenario: User is able to delete a Document
    Given User will go to Document screen
    When User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name    |
      | PB-1 Legal Entity Name  |
      | Client-1 Legal Entity Name   |
      | EB-1 Legal Entity Name     |
    And user will select Column Values on Document listing screen
      |Column Name                   |value                        |
      |PB-1 Legal Entity Name        |CITIGROUP INC.               |
      |EB-1 Legal Entity Name        |ABCA Opportunities Fund      |
      |Client-1 Legal Entity Name    |ABCA Opportunities Fund      |
    And User deletes the document if it exists
    When User creates a document through API
      |Payload path|
      |src/test/java/resources/DocCreationPost.json|
    And User refreshes the document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                        |
      |PB-1 Legal Entity Name        |CITIGROUP INC.               |
      |EB-1 Legal Entity Name        |ABCA Opportunities Fund      |
      |Client-1 Legal Entity Name    |ABCA Opportunities Fund      |
    And user validates the document is created
    And User deletes the document created through API
    And User creates a document through API
      |Payload path|
      |src/test/java/resources/DocCreationPost.json|
    And User refreshes the document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                        |
      |PB-1 Legal Entity Name        |CITIGROUP INC.               |
      |EB-1 Legal Entity Name        |ABCA Opportunities Fund      |
      |Client-1 Legal Entity Name    |ABCA Opportunities Fund      |
    And user validates the document is created