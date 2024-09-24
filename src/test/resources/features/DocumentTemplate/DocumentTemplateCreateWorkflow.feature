@DMS-378 @DMS-555
@smoke @document
@document_type=4-way
Feature: Document template create new template workflows

  Scenario:User is able to create a template
    Given User will go to Document template screen
    Then User will be redirected to create screen after clicking create New template button
    And User input details to create a new Document Template
      | Template Name    | Organisation | Doc Type |
      | TestSampleTemp_| OSTTRA       | 4 way    |
    And User will click next and gets redirected to other create screen
    When User will click on the Approval Workflow tab
    Then User will use drag and drop option required for approval sequence and click next
    When User will click on the enforcement rules tab
    And User will fill the required enforcement rules and click next
    And User will click on the CK editor and type text into document content
      | Legal Terms              |
      | Test for Legal Term |
    And Click submit for document template

  Scenario:User is able to Save as Draft the template
    Given User will go to Document template screen
    And User will be redirected to create screen after clicking create New template button
    And User input details to create a new Document Template
      | Template Name     | Organisation | Doc Type |
      | TestSampleTemp2_| OSTTRA       | 4 way    |
    And User will click next and gets redirected to other create screen
    When User will click on the Approval Workflow tab
    Then User will use drag and drop option required for approval sequence and click next
    When User will click on the enforcement rules tab
    And User will fill the required enforcement rules
    And User click Save As Draft for document template








