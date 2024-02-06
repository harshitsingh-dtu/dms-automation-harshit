@DMS-113 @DMS-386
@smoke
@approvalmatrix
@approvalgroup
@dmsphase1
Feature: Workflows for create screen of Approval matrix

  @TC-1411*
  Scenario: Verify User reaches Approval Matrix create screen
    Given User is on the create approval matrix screen

  @TC-1412*
  Scenario: user can see all elements on the create screen
    Given User is on the create approval matrix screen
    Then user can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
      |organization filter|LEI filter                                |org type filter|doc type filter|
      |CITIGROUP INC.     |CITIGROUP INC.     |Client             |4 Way          |
    And User can see the cancel button on the create approval matrix screen
    And User can see the submit button on the create approval matrix screen

  @TC-1414*
  Scenario: user will create approval matrix group
    Given User is on the create approval matrix screen
    Then user can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
      | organization filter | LEI filter   | org type filter | doc type filter |
      |CITIGROUP INC.     |CITIGROUP INC.     |Client             |4 Way          |
    And User can see and click the next button on the create approval matrix screen
    Then user will select document action and approval groups
      | Document Action    | approval groups |
      | Terminate Document |Test_client_4Way|
    And user will submit


