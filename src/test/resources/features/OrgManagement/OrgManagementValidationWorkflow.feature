@DMS-13
  @smoke
Feature: Workflow of Organization Management Validation


  Scenario: Validation of elements present on the organization screen
    Given User is on the organization Screen
    Then User will be able to see predictive search bar and type for searching LEI id's
    |search lei|
    |JPMORGAN CHASE & CO.|
    And User will be able to see table consisting of columns LEI id, Name of organization, Address and action
    And User will be able to see update button

    Scenario: Validation that when a LEI is searched, information is visible on the listing screen
      Given User is on the organization Screen
      When User will be able to see predictive search bar and type for searching LEI id's
    |search lei|
    |JPMORGAN CHASE & CO.|
      Then User will be able to see the information regarding the LEI on the listing screen