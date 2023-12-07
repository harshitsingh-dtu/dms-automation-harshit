@DMS-13 @smoke
@orgmanagement
Feature: Workflow for Organization Management Update Functionality
  Scenario: User is able to update PB org type
    Given User is on the organization update screen
    |listing screen search lei|
    |JPMORGAN CHASE & CO.|
    When User searches for the LEI in the search bar
    |update screen search lei|
    |JPMORGAN CHASE & CO.|
    Then User is able to change the status of PB org type
    And Save the changes by clicking on submit

  Scenario: User is able to update EB org type
    Given User is on the organization update screen
      |listing screen search lei|
      |JPMORGAN CHASE & CO.|
    When User searches for the LEI in the search bar
      |update screen search lei|
      |JPMORGAN CHASE & CO.|
    Then User is able to change the status of EB org type
    And Save the changes by clicking on submit

  Scenario: User is able to update Client org type
    Given User is on the organization update screen
      |listing screen search lei|
      |JPMORGAN CHASE & CO.|
    When User searches for the LEI in the search bar
      |update screen search lei|
      |JPMORGAN CHASE & CO.|
    Then User is able to change the status of Client org type
    And Save the changes by clicking on submit

    Scenario: User is able to update the Org type status
      Given User is on the organization update screen
        |listing screen search lei|
        |JPMORGAN CHASE & CO.|
      When User searches for the LEI in the search bar
        |update screen search lei|
        |JPMORGAN CHASE & CO.|
      Then User is able to change the status of org type
      |Org type|
      |PB|
      And Save the changes by clicking on submit

      Scenario: User is able to change online to lite
        Given User is on the organization update screen
          |listing screen search lei|
          |JPMORGAN CHASE & CO.|
        When User searches for the LEI in the search bar
          |update screen search lei|
          |JPMORGAN CHASE & CO.|
        Then User is able to change the status of org type from online to lite
          |Org type|
          |PB|
        And Save the changes by clicking on submit

  Scenario: User is able to change lite to online
    Given User is on the organization update screen
      |listing screen search lei|
      |JPMORGAN CHASE & CO.|
    When User searches for the LEI in the search bar
      |update screen search lei|
      |JPMORGAN CHASE & CO.|
    Then User is able to change the status of org type from lite to online
      |Org type|
      |PB|
    And Save the changes by clicking on submit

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




