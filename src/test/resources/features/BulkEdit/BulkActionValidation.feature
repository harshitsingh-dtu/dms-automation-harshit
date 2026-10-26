@Regression @document_type=4-way @BulkAction
@US=DMGS-7341 @US=DMGS-10067

Feature: Validatation for Bulk Action Drop-down

  @TC=04
  Scenario: Validate where multiple legal entities could apply then the PB or EB values should be not be defaulted for the initiator dropdown
    Given User is on Document Page
    Then User clicks on Bulk Action button
    And User selects Approve from Bulk Action menu
    Then User will select doc type for approval
      | Doc Type |
      | 4 way   |
    Then User validates No Value should be coming for Acting As field in Bulk Action
    Then User clicks on Cancel button
    Then User clicks on Bulk Action button
    And User selects Approve from Bulk Action menu
    Then User will select doc type for approval
      | Doc Type |
      | DN       |
    Then User validates No Value should be coming for Acting As field in Bulk Action

  Scenario: Verify show only latest version checkbox and total records and selected button are visible
    Given User is on Document Page
    Then User clicks on BulkAction button
    Then User clicks on editButton for BulkEdit
    Then User will select doc type for edit
      | Doc Type |
      | DN    |
    Then User will select acting as LEIs for edit
      | Acting as          |
      |254900SLCV8KI86BHL86|
    And User will select action type for edit
      | Action type |
      | EDIT LIMIT|
    Then User clicks on NextButton
    Then The Show only latest version checkbox should be checked by default
    Then User clicks on Show latest version screen checkbox
    Then User stores the first Document ID from Document dashboard and searches it
    Then  The bottom bar total records and selected count elements should be visible
    Then User clicks on Cancel button
    Then User clicks on BulkAction button
    Then User clicks on editButton for BulkEdit
    Then User will select doc type for edit
      | Doc Type |
      | DN    |
    Then User will select acting as LEIs for edit
      | Acting as          |
      |254900SLCV8KI86BHL86|
    And User will select action type for edit
      | Action type |
      | REMOVE CURRENCY|
    Then User clicks on NextButton
    Then The Show only latest version checkbox should be checked by default
    Then User clicks on Show latest version screen checkbox
    Then User stores the first Document ID from Document dashboard and searches it
    Then  The bottom bar total records and selected count elements should be visible
    Then User clicks on Cancel button