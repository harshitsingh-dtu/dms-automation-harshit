@DMS-990
@dmsphase1
@bulkedit

@TC--->#
Feature: Workflow for Bulk Edit Approval Validation

  Scenario: User is able to bulk approve the documents
    Given User is on Document Page
    Then User clicks on Bulk Action button
    And User selects Approve from Bulk Action menu
    Then User will select doc type for approval
      | Doc Type |
      | 4 way   |
    Then User will select acting as LEIs for approval
      | Acting as      |
      |anand bhawan|
    And User will select approval group for approval
      | Approval Group |
      |test__approval@group|

#    Then User will select acting as LEIs for terminate
#      | Acting as      |
#      | CITIGROUP INC. |
    Then User clicks on Next button
    Then User selects all documents that needs to be approved
    And click on Approve button





