@orgmanagement
@document_type=4-way @PulseCheck
Feature: Organization Management Functionality

      Scenario: User is able to change online to lite
        Given User is on the organization update screen
          |listing screen search lei|
          |citigroup|
        When User searches for the LEI in the search bar
          |update screen search lei|
          |citigroup|
        Then User is able to change the status of org type from online to lite
          |Org type|
          |PB|

  Scenario: User is able to change lite to online
    Given User is on the organization update screen
      |listing screen search lei|
      |citigroup|
    When User searches for the LEI in the search bar
      |update screen search lei|
      |citigroup|
    Then User is able to change the status of org type from lite to online
      |Org type|
      |PB|

  Scenario: User is able to see all the elements on the Organization Update screen
    Given User will reach the Organization section
    And User is on the update screen
    When User should be able to see all the details of the Organization
    And User should be able to see predictive search bar
    And User should be able to see LEI org type status table
    And User should be able to see cancel button
    And User should be able to see submit button




