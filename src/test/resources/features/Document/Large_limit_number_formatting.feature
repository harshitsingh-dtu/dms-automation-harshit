@Regression @ValidatingLimitValueFormat @US=DMGS-7414


Feature: Validating Limit number formatting

  @TC01 @TC02
  Scenario:  Verify the limit number formatting
    Given User is on the all document screen
    Then User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name                |
      | PB-1 Legal Entity Name     |
      | EB-1 Legal Entity Name     |
      | Client-1 Legal Entity Name |
    And user will select Column Values on Document listing screen
      | Column Name                | value                                                                                                     |
      | PB-1 Legal Entity Name     | G. Wubbe Holding B.V.                                                                                     |
      | EB-1 Legal Entity Name     | ICICI Bank Canada                                                                                         |
      | Client-1 Legal Entity Name | MAXIS VENTURE CAPITAL PORTFOLIO MANAGEMENT INC. TEMPLETON Türkiye FUND II VENTURE CAPITAL INVESTMENT FUND |
      | Document Status            | Enforced                                                                                                  |
    Then User clicks on edit icon
    And User select Action type in the edit pop up screen
      | action type   |
      | Edit Document |
    And click on the submit button on the edit pop up screen
    And User clicks on Limit Scope
    Then User waits for 5 seconds
    Then User clicks on limit line edit icon and enters value
      | 999999999999999 |
    And User clicks on Save As Draft button
    Then User validates the message
      | Limit scope updated successfully |
    Then User clicks on Cancel button
    And user will select Column Values on Document listing screen
      | Column Name                | value                                                                                                     |
      | PB-1 Legal Entity Name     | G. Wubbe Holding B.V.                                                                                     |
      | EB-1 Legal Entity Name     | ICICI Bank Canada                                                                                         |
      | Client-1 Legal Entity Name | MAXIS VENTURE CAPITAL PORTFOLIO MANAGEMENT INC. TEMPLETON Türkiye FUND II VENTURE CAPITAL INVESTMENT FUND |
      | Document Status            | Draft                                                                                                     |
    And User clicks on Preview of Document
    Then User validates the limit value in the limit line in Pdf
      | limit value           |
      | $ 999,999,999,999,999 |
    And User clicks on close button
    And User click on delete button
    Then User validates the Document approved message
      | Document is deleted |
