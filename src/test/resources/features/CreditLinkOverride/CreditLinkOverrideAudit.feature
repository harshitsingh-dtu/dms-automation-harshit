@Regression @CreditLinkOverrideAudit
@US=DMGS-7364

Feature: Validating Audit History of Screens and Functionality

  Scenario: Validate User can see what has changed after making a change to the CreditLink Overrrides
    Given User is on the CL override screen
    Then User validates the CL override Page
    And User searches for the LEI in the search bar
      |update screen search lei   |
      |JP MORGAN DIVERSIFIED RISK |
    Then User clicks on update button
    Then User will select the Doc type for CL Overrride
      |Doc Type|
      |DN      |
    Then User clicks on edit icon
    Then User Enters the text PB Column
      |Testing|
    Then User clicks on Save button for PB Override
    Then User will click on Submit Button
    Then User validates the message
      |Data saved successfully|
    Then User clicks on Audit button for CL Override
    And User Validates the CL Override Audit history Screen
    And User Validates the data on Cl Override Audit history Screen
      |Updated By                       | Event Changes                         |
      |hsbc.test1@testsso.osttra.com    | PB Override ID was Added as 'Testing' |

  Scenario: Validate User can see removing the Override ID to the CreditLink Overrrides
    Given User is on the CL override screen
    Then User validates the CL override Page
    And User searches for the LEI in the search bar
      |update screen search lei   |
      |JP MORGAN DIVERSIFIED RISK |
    Then User clicks on update button
    Then User will select the Doc type for CL Overrride
      |Doc Type|
      |DN      |
    Then User clicks on edit icon
    Then User removes the PB value
    Then User clicks on Save button for PB Override
    Then User will click on Submit Button
    Then User validates the message
      |Data saved successfully|
    Then User clicks on Audit button for CL Override
    And User Validates the CL Override Audit history Screen
    And User Validates the data on Cl Override Audit history Screen
      |Updated By                       | Event Changes                |
      |hsbc.test1@testsso.osttra.com    | PB Override ID was Removed   |