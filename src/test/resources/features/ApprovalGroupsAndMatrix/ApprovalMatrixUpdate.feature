@DMS-113 @DMS-386
@smoke
@approvalgroup
Feature: Approval matrix update workflow

  @TC-1409 @Bug/DMS-1377
  Scenario: Update screen validations
    Given user is on approval matrix listing screen
    When user seaches for a approval matrix
    |approval matrix|
    | CITIGROUP INC.  |
    Then user clicks on the update button
    And user reaches on the update screen of the approval matrix

  @TC-1413
  Scenario: verify information on update/edit approval matrix page
    Given User is on the create approval matrix screen
    Then user can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
      | organization filter  | LEI filter              | org type filter | doc type filter |
      |1355 STORM PARKWAY LLC| 1355 STORM PARKWAY LLC| EB              | 4 Way           |
#    And User can see and click the submit button on the create approval matrix screen
#    Then User will see approval matrix information
#    And User will see document action dropdown
#    And User will see approval groups dropdown

  @TC-1421
    Scenario: user is able to update approval matrix
      Given user is on approval matrix listing screen
      When user seaches for a approval matrix
        | approval matrix |
        | ANAND BHAWAN|
      And user clicks on the update button
      Then user will select document action and approval groups
        | Document Action    | approval groups |
        | EDIT LIMIT DECREASE| anand_client|
      And user will submit


  Scenario: User can remove approval groups from approval matrix
    Given user is on approval matrix listing screen
    When user seaches for a approval matrix
      | approval matrix |
      |ANAND BHAWAN|
    And user clicks on the update button
    Then User will search for the approval group to be removed from approval matrix and remove it
      |Document Action|approval groups|
      |NEW DOCUMENT   |anand_client|
    And user will submit
