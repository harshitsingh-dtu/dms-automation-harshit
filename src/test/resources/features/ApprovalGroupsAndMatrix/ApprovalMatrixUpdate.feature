@DMS-113 @DMS-386
@smoke
Feature: Approval matrix update workflow
  Scenario: Update screen validations
    Given user is on approval matrix listing screen
    When user seaches for a approval matrix
    |approval matrix|
    |CITIGROUP INC. |
    Then user clicks on the update button
    And user reaches on the update screen of the approval matrix

    Scenario: user is able to update approval matrix
      Given user is on approval matrix listing screen
      When user seaches for a approval matrix
        |approval matrix|
        |CITIGROUP INC. |
      And user clicks on the update button
      Then user will select document action and approval groups
      And user will submit
