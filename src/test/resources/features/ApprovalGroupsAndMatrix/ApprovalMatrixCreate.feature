@DMS-113 @DMS-386
  @smoke
Feature: Workflows for create screen of Approval matrix
  Scenario: user can see all elements on the create screen
    Given User is on the create approval matrix screen
    Then user can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
      |organization filter|LEI filter|org type filter|doc type filter|
      |JPMORGAN CHASE & CO.|JPMORGAN CHASE & CO.|EB  |4 Way          |
    And User can see the cancel button on the create approval matrix screen
    And User can see the submit button on the create approval matrix screen

    Scenario: user will create approval matrix group
      Given User is on the create approval matrix screen
      Then user can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
        |organization filter|LEI filter|org type filter|doc type filter|
        |JPMORGAN CHASE & CO.|JPMORGAN CHASE & CO.|EB  |4 Way          |
      And User can see and click the submit button on the create approval matrix screen
      Then user will select document action and approval groups
      |Document Action|   |approval groups|
      |Terminate Document||test_auto14:27:00.615839700|
      And user will submit