Feature: Workflow for Create new Approval group
  Scenario: User is able to create new approval group
    Given User is on create new approval group screen
    When User fills the group name
    And User fills the organization name
    And User fills the LEI's
    And User fills the org type
    And clicks on next
    Then user is redirected to second screen for new approval screen
#    And User will search for the users to be added and add them
#    And  User will submit the changes after adding users to the approval group