@DMS-13
  @smoke
Feature: Org Management Update Functionality validation
  Scenario: User goes to Update screen
    Given User will reach the Organization section
    When User will click on the Update button
    Then User will reach on the Update screen

  Scenario: User is able to see Organization Information
    Given User will reach the Organization section
    And User will click on the Update button
    And User will reach on the Update screen
    Then User should be able to see all the details of the Organization

  Scenario: User is able to see all the elements on the Organization Update screen
    Given User will reach the Organization section
    And User is on the update screen
    When User should be able to see all the details of the Organization
    And User should be able to see predictive search bar
    And User should be able to see LEI org type status table
    And User should be able to see cancel button
    And User should be able to see submit button



