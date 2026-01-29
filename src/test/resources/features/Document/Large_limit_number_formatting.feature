
@Regression
  @US=7414
Feature: Validating Limit number formatting
  @TC01 @TC02
Scenario:  Verify the limit number formatting
  Given User is on the all document screen
  And user will select Column Values on Document listing screen
    |Column Name                   |value               |
    |PB-1 Legal Entity Name        |G. Wubbe Holding B.V. |
    |EB-1 Legal Entity Name        |  ICICI Bank Canada|
    |Client-1 Legal Entity Name    |MAXIS VENTURE CAPITAL PORTFOLIO MANAGEMENT INC. TEMPLETON Türkiye FUND II VENTURE CAPITAL INVESTMENT FUND       |
    |Document Status               |Enforce               |
    Then User clicks on edit icon
    And User select Action type in the edit pop up screen
    | action type   |
    | Edit Document |
  And click on the submit button on the edit pop up screen
  And User clicks on Limit Scope
Then User waits for 5 seconds
Then User clicks on limit line edit icon and enters value
| 999999999999999 |
Then User validate the formatting of long numbers
Then User clicks on Next button
Then User validates the message
| Limit scope updated successfully |
