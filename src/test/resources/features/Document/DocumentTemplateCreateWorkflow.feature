@378 @555
Feature: Document template create new template workflows

  @smoke
  Scenario:User is able to create a template
    Given User will go to Document template screen
    And User will be redirected to create screen after clicking create New template button
#    And User will be able to see all the elements on the create new template screen
    And User is able to type into the fields
    And User will click next and gets redirected to other create screen
    When User will click on the Approval Workflow tab
    Then User will use drag and drop option required for approval sequence and click next
    When User will click on the enforcement rules tab
    And User will fill the required enforcement rules and click next
    And User will fill the required legal terms
    And Click submit for document template

  @smoke
  Scenario:User is able to Save as Draft the template
    Given User will go to Document template screen
    And User will be redirected to create screen after clicking create New template button
    And User is able to type into the fields
    And User will click next and gets redirected to other create screen
    When User will click on the Approval Workflow tab
    Then User will use drag and drop option required for approval sequence and click next
    And User click Save As Draft for document template