@DMS-378 @DMS-555
@smoke @document
@document_type=4-way
Feature: Document template update workflows

  Scenario:validate document template update screen
    Given User will go to Document template screen
    And User will search for the document template
      | Document Name    |
      |TestSampleTemp_|
    And User will reach the document template update screen
    Then User can see all the elements on the screen

  Scenario: validate approval workflow & enforcement rules elements
    Given User will go to Document template screen
    And User will search for the document template
      | Document Name    |
      |TestSampleTemp_|
    And User will reach the document template update screen
    When User will click on the Approval Workflow tab
    Then User will use drag and drop option required for approval sequence and click next
    When User will click on the enforcement rules tab
    Then User will see all the elements of the enforcement rules
    And User will fill the required enforcement rules and click next
    And User will fill the required legal terms
      | Legal Terms              |
      | Test for Legal Term |
    And click submit for document template