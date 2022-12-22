Feature: Workflow of Organization Management Validation

  @ValidationWorkflow
  Scenario: Validation of elements present on the organization screen
    Given User is on the organization Screen
    Then User will be able to see predictive search bar and type for searching LEI id's
    And User will be able to see table consisting of columns LEI id, Name of organization, Address and action
    And User will be able to see update button

    Scenario: Validation that when a LEI is searched, information is visible on the listing screen
      Given User is on the organization Screen
      When User will be able to see predictive search bar and type for searching LEI id's
      Then User will be able to see the information regarding the LEI on the listing screen