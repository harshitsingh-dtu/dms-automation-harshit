@document_type=4-way @PulseCheck
@DocumentTemplate
Feature: Document template creation

  Scenario:User is able to create a template
    Given User will go to Document template screen
    Then User will be redirected to create screen after clicking create New template button
    And User input details to create a new Document Template
      | Template Name    | Organisation | Doc Type |
      | AutomationTest   | OSTTRA       | 4 way    |
    And User will click next and gets redirected to other create screen
    When User will click on the Approval Workflow tab
    Then User will use drag and drop PB1 to approval Seq 1 in Document and Click on next button
    When User will click on the enforcement rules tab
    And User will fill the required enforcement rules and click next
    Then User will click on the CK editor and type text into document content
      | Document content             |
      | Test for Legal Term |
    And Click submit for document template
    And User validates Document Template Screen