@Regression @CreditLinkOverrideFunction  @US-6274

Feature: Validating Creditlink Override Functionality

  @TC=01
  Scenario: Verify that Creditlink Override is inside Organisation Dropdown
    Then User clicks on Menu bar on Dashboard
    Then User clicks on the Organisation Dropdown
    And Verify CreditLink Override is present

  @TC=03 @TC=05
  Scenario: Verify that User can set and then save CreditLink Override Lei's for PB/EB/Client
    Given User is on the CL override screen
    Then User validates the CL override Page
    And User searches for the LEI in the search bar
      | update screen search lei       |
      | ABC ARBITRAGE ASSET MANAGEMENT |
    Then User clicks on update button
    Then User will select the Doc type for CL Overrride
      | Doc Type |
      | DN       |
    Then User clicks on edit icon
    Then User removes the value from PB, EB, Client if not empty
    Then User Enter the text PB Column
    Then User Enters the text EB Column
    Then User Enters the text Client Column
    Then User clicks on Save button for Override Values
    Then User will click on Submit Button
    Then User validates the message
      | Data saved successfully |

  @TC=04
  Scenario: Verify that User can set and then save CreditLink Override Lei's for PB/Client
    Given User is on the CL override screen
    Then User validates the CL override Page
    And User searches for the LEI in the search bar
      | update screen search lei       |
      | ABC ARBITRAGE ASSET MANAGEMENT |
    Then User clicks on update button
    Then User will select the Doc type for CL Overrride
      | Doc Type |
      | 4 Way    |
    Then User clicks on edit icon
    Then User removes the value from PB, Client if not empty
    Then User Enter the text PB Column
    Then User Enters the text Client Column
    Then User clicks on Save button for Override Values
    Then User will click on Submit Button
    Then User validates the message
      | Data saved successfully |

    @TC=06
      Scenario: To Verify whether Override ID's have a maximum length of 100 characters
      Given User is on the CL override screen
      Then User validates the CL override Page
      And User searches for the LEI in the search bar
        | update screen search lei       |
        | ABC ARBITRAGE ASSET MANAGEMENT |
      Then User clicks on update button
      Then User will select the Doc type for CL Overrride
        | Doc Type |
        | DN       |
      Then User clicks on edit icon
      Then User removes the value from PB, EB, Client if not empty
      Then User puts the value of ID's till 100th position

  @TC=07
   Scenario: Verify that User can save the information only by clicking submit button
    Given User is on the CL override screen
    Then User validates the CL override Page
    And User searches for the LEI in the search bar
      | update screen search lei       |
      | ABC ARBITRAGE ASSET MANAGEMENT |
    Then User clicks on update button
    Then User will select the Doc type for CL Overrride
      | Doc Type |
      | DN       |
    Then User clicks on edit icon
    Then User removes the value from PB, EB, Client if not empty
    Then User Enter the text PB Column
    Then User Enters the text EB Column
    Then User Enters the text Client Column
    Then User clicks on Save button for Override Values
    And User verifies whether Save message appears or not
      | Data saved successfully |

    @TC=08
    Scenario: Verify the cancel button
      Given User is on the CL override screen
      Then User validates the CL override Page
      And User searches for the LEI in the search bar
        | update screen search lei       |
        | ABC ARBITRAGE ASSET MANAGEMENT |
      Then User clicks on update button
      And User clicks on Cancel button
      Then User validates the CL override Page

      @TC=02
      Scenario: To validate columns and buttons over the CL Override Screen
        Given User is on the CL override screen
        Then User validates column Lei, Legal Entity Name and Action columns are present
        And User searches for the LEI in the search bar
          | update screen search lei       |
          | ABC ARBITRAGE ASSET MANAGEMENT |
        Then User clicks on update button
        And User validates column Organisation Id and name, active users, total users
        Then User clicks on Cancel button