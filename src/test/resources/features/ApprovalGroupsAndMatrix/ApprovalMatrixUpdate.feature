@DMS-113 @DMS-386
@smoke
@approvalgroup
@document_type=4-way
Feature: Approval matrix update workflow

  @TC-1409 @Bug/DMS-1377
  Scenario: Update screen validations
    Given user is on approval matrix listing screen
    When user seaches for a approval matrix
      |approval matrix|
      |CITIGROUP INC.  |
    Then user clicks on the update button
    And user reaches on the update screen of the approval matrix

  @TC-1413
  Scenario: verify information on update/edit approval matrix page
    Given user is on approval matrix listing screen
    When user seaches for a approval matrix
      |approval matrix|
      |CITIGROUP INC.  |
    Then user clicks on the update button
    Then User will see approval matrix information
    And User will see document action dropdown
    And User will see approval groups dropdown

  @TC-1421
  Scenario: user is able to update approval matrix
    Given user is on approval matrix listing screen
    When user seaches for a approval matrix
      | approval matrix |
      |CITIGROUP INC.  |
    And user clicks on the update button
    Then user will select document action and approval groups
      | Document Action    | approval groups  |
      | EDIT LIMIT DECREASE|Approval_group_auto_test_|
    And user will submit


  Scenario: User can remove approval groups from approval matrix
    Given user is on approval matrix listing screen
    When user seaches for a approval matrix
      | approval matrix |
      |CITIGROUP INC.  |
    And user clicks on the update button
    Then User will search for the approval group to be removed from approval matrix and remove it
      |Document Action|approval groups|
<<<<<<< HEAD
      | EDIT LIMIT DECREASE|Approval_group_auto_test_|
=======
      |NEW DOCUMENT   | Osttra Client|
>>>>>>> temp_realese4
    And user will submit