Feature: Approval matrix create screen workflows
  Scenario: user can see all elements on the create screen
    Given User is on the create approval matrix screen
    Then User can see the organization filter and type into it
    And User can see the LEIs filter and type into it
    And User can see the Org type filter and type into it
    And User can see the Doc type filter and type into it
    And User can see the cancel button on the create approval matrix screen
    And User can see the submit button on the create approval matrix screen

    Scenario: user will create approval matrix group
      Given User is on the create approval matrix screen
      And User can see the organization filter and type into it
      And User can see the LEIs filter and type into it
      And User can see the Org type filter and type into it
      And User can see the Doc type filter and type into it
      And User can see and click the submit button on the create approval matrix screen
      Then user will select document action and approval groups
      And user will submit