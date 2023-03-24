@DMS-13 @smoke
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
