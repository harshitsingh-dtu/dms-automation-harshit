@DMS-990

Feature: Workflow for Bulk Edit Approval Validation

  Scenario: User is able to bulk approve the documents
    Given User is on Document Page
    Then User clicks on Bulk Action button
    And User selects Approve from Bulk Action menu
    Then User will select acting as LEIs for approval
      | Acting as      |
      | CITIGROUP INC. |
    And User will select approval group for approval
      | Approval Group |
      | CITI_PB_risk   |
    Then User clicks on Next button
    Then User selects all documents that needs to be approved
    And click on Approve button