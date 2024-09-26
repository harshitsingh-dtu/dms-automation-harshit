@regression
@documenttemplate @DocumentTemplateUpdate
@document_type=4-way

Feature: Document template update workflows

  @TC-2714
  Scenario:validate document search functionality
    Given User will go to Document template screen
    And User will search for the document template
      | Document Name    |
      |Autotest|
    And User will reach the document template update screen
    Then User can see all the elements on the screen

  @TC-1352
  Scenario: validate Document template update functionality
    Given User will go to Document template screen
    And User will search for the document template
      | Document Name    |
      |Autotest|
    And User will reach the document template update screen
    When User will click on the Approval Workflow tab
    Then User will use drag and drop option required for approval sequence and click next
    When User will click on the enforcement rules tab
    Then User will see all the elements of the enforcement rules
    And User will fill the required enforcement rules and click next
    And user will be able to see no.of connected user and CK editor
    And User will click on the CK editor and type text into document content
      |Document content|
      | testing     |
    And User will click on Submit button and redirect to Document template listing screen