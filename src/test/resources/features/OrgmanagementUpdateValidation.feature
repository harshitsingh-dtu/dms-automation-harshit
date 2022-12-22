Feature: Org Managment Update Functionality validation
  Scenario: User goes to Update screen
    Given User will reach the Organization section
    When User will click on the Update button
    Then User will reach on the Update screen

  Scenario: User is able to see Organization Information
    Given User is on the update screen
    When User go to the organization information
    Then User should be able to see all the details of the Organization

  Scenario: User is able to see all the elements on the Organization Update screen
    Given User is on the update screen
    When User should be able to see all the details of the Organization
    And User should be able to see predictive search bar
    And User should be able to see LEI org type status table
    And User should be able to see cancel button
    And User should be able to see submit button


  Scenario: User is able to update the LEI
    Given User is on the update screen
    When User has performed some actions
    And User will click on the submit button
    Then Changes would be made
#
#  Scenario: User is able to change the org status
#    Given User is on the update screen
#    When User will change the org status
#    And User will click on the submit button
#    Then User is able to change the status of org status

