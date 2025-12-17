@LimitLine_Delta_Validations @Regression
@US=DMGS-6878

Feature: Validate Delta functionality for Limit line in DF/4Way (Uses MR @DraftDF)

@TC_01
Scenario: Verify that application throws validation when FX-Cash is select for Limit line -DF
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name   |value                                    |
      |PB Name       |OSTTRA INDIA SERVICES PRIVATE LIMITED    |
      |EB Name       |ABC ARBITRAGE                            |
    And user clicks on Document Edit icon
    And User waits for 5 seconds
    And User clicks on Limit Scope
    And User will input Calculation Type
      |Calculation Type|
      |DSL|
    And User will input Netting Type
      |Netting Type|
      |Greater L/S |
    Then User enter Bullion Trades in Limit Scope
      |Exclude Metals|
    Then User will input Delta
      |Delta|
      |Yes  |
    Then User will input Product family
      |Product Family|
      | Cash   |
    Then User will input Exclude CLS from calculation
      |Exclude CLS|
      |Yes        |
    Then User clicks on Add Limit button
    Then User validates the message
        |Delta and product family selection is invalid|

  @TC_02
  Scenario: Verify that user is able to add/edit limit line if either exotic or Vanilla options are selected for Limit line -DF
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name   |value                                    |
      |PB Name       |OSTTRA INDIA SERVICES PRIVATE LIMITED    |
      |EB Name       |ABC ARBITRAGE                            |
    And user clicks on Document Edit icon
    And User waits for 5 seconds
    And User clicks on Limit Scope
    And User will input Calculation Type
      |Calculation Type|
      |DSL|
    And User will input Netting Type
      |Netting Type|
      |Greater L/S |
    Then User enter Bullion Trades in Limit Scope
      |Exclude Metals|
    Then User will input Delta
      |Delta|
      |Yes  |
    Then User will input Product family
      |Product Family   |
      | Cash            |
      | Vanilla Options |
      | Volatility      |
      | Bullion         |
    Then User will input Exclude CLS from calculation
      | Exclude CLS |
      | Yes         |
    Then User clicks on Add Limit button
    Then User clicks on Save As Draft button
    Then User validates the message
      |Limit scope updated successfully|
    Then User clicks on edit icon
    Then User edit the Product family
      |Product Family   |
      | Cash            |
      | Volatility      |
      | Bullion         |
    And User click on save icon for limit line for DF
    Then User validates the message
      |Delta and product family selection is invalid|
    Then User clicks on Delete icon for limit line
    Then User clicks on Save As Draft button
    Then User validates the message
      |Limit scope updated successfully|

    @TC_03
  Scenario: Verify that application throws validation when FX-Cash is select for Limit line -DF Copy
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name         |value                |
      |Lifecycle status    |Approved             |
    And User validates the Copy icon and clicks on it
    Then User select acting as
      | Acting As |
      | PB        |
    And User select the LEIs
      |Prime Broker 1      |OSTTRA INDIA SERVICES PRIVATE LIMITED   |
      |EB 1                |JP MORGAN DIVERSIFIED RISK              |
    And Verify next button and click
    And User validates the message
      |Document copied successfully.|
    And User waits for 3 seconds
    And User clicks on Limit Scope
    And User will input Calculation Type
      |Calculation Type|
      |DSL|
    And User will input Netting Type
      |Netting Type|
      |Greater L/S |
    Then User enter Bullion Trades in Limit Scope
      |Exclude Metals|
    Then User will input Delta
      |Delta|
      |Yes  |
    Then User will input Product family
      |Product Family|
      | Cash   |
    Then User will input Exclude CLS from calculation
      |Exclude CLS|
      |Yes        |
    Then User clicks on Add Limit button
    Then User validates the message
      |Delta and product family selection is invalid|

  @TC_04
  Scenario: Verify that user is able to add limit line if either exotic or Vanilla options are selected for Limit line for copied DF
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name   |value                                    |
      |PB Name       |OSTTRA INDIA SERVICES PRIVATE LIMITED    |
      |EB Name       |JP MORGAN DIVERSIFIED RISK               |
    And user clicks on Document Edit icon
    And User waits for 5 seconds
    And User clicks on Limit Scope
    And User will input Calculation Type
      |Calculation Type|
      |DSL|
    And User will input Netting Type
      |Netting Type|
      |Greater L/S |
    Then User enter Bullion Trades in Limit Scope
      |Exclude Metals|
    Then User will input Delta
      |Delta|
      |Yes  |
    Then User will input Product family
      |Product Family   |
      | Cash            |
      | Vanilla Options |
      | Volatility      |
      | Bullion         |
    Then User will input Exclude CLS from calculation
      | Exclude CLS |
      | Yes         |
    Then User clicks on Add Limit button
    Then User clicks on Save As Draft button
    Then User validates the message
      |Limit scope updated successfully|
    Then User clicks on edit icon
    Then User edit the Product family
      |Product Family   |
      | Cash            |
      | Volatility      |
      | Bullion         |
    And User click on save icon for limit line for DF
    Then User validates the message
      |Delta and product family selection is invalid|
    Then User clicks on Delete icon for limit line
    Then User clicks on Save As Draft button
    Then User validates the message
      |Limit scope updated successfully|

  @ResetData @DFCopyReset
  Scenario: Deleting the DF-Copy dataset
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name   |value                                    |
      |PB Name       |OSTTRA INDIA SERVICES PRIVATE LIMITED    |
      |EB Name       |JP MORGAN DIVERSIFIED RISK               |
    And User click on delete button
    Then User validates the Document approved message
      |Document is deleted|

@TC_05
  Scenario: Verify that application throws validation when FX-Cash is select for Limit line - 4way
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |Client-1 Legal Entity Name    |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |PB-2 Legal Entity Name        |CITIC Capital China Partners III, L.P.      |
      |Client-2 Legal Entity Name    |CITIC Capital China Partners III, L.P.      |
    Then User clicks on edit icon
    Then User waits for 5 seconds
    And User clicks on Limit Scope
    And User will input Calculation Type
      |Calculation Type|
      |DSL|
    And User will input Limit Value
      |Limit Value|
      |999999999999999|
    And User will input Netting Type
      |Netting Type|
      |Greater L/S |
    Then User enter Bullion Trades in Limit Scope
      |Exclude Metals|
    Then User will input Delta
      |Delta|
      |Yes  |
    Then User will input Product family
      |Product Family   |
      | Cash            |
      | Volatility      |
      | Bullion         |
    Then User will input Exclude CLS from calculation
      |Exclude CLS|
      |Yes        |
    Then User clicks on Add Limit button
    Then User clicks on Next button
    And User validates the message
      |Delta and product family selection is invalid|
    Then User will input Product family
      |Product Family   |
      | Select All      |
  Then User clicks on Add Limit button
  Then User clicks on Save As Draft button
  Then User validates the message
    |Limit scope updated successfully|
  Then User clicks on edit icon
  Then User edit the Product family
    |Product Family   |
    | Cash            |
    | Volatility      |
    | Bullion         |
  And User click on save icon for limit line for DF
  Then User validates the message
    |Delta and product family selection is invalid|
  Then User clicks on Delete icon for limit line
  Then User clicks on Save As Draft button
  Then User validates the message
    |Limit scope updated successfully|

@TC_06
Scenario: Verify that application throws validation when FX-Cash is select for Limit line -copied Document preview screen for Limit Scope
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      | Document Type                | 4 way               |
      | Document Status              |Enforced             |
    And User validates the Copy icon and clicks on it
    Then User select acting as
      | Acting As |
      | PB        |
    Then User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1     | Clients 1                                | Prime Broker 2                        |Clients 2                              |
      | Ace child entity_2 | CITIC Capital China Partners III, L.P.   |OSTTRA INDIA SERVICES PRIVATE LIMITED |OSTTRA INDIA SERVICES PRIVATE LIMITED  |
    Then User clicks on Next button
    And User validates the message
      |Document copied successfully.|
    And User waits for 3 seconds
    And User clicks on Limit Scope
    And User will input Calculation Type
      |Calculation Type|
      |DSL|
    And User will input Limit Value
      |Limit Value|
      |999999999999999|
    And User will input Netting Type
      |Netting Type|
      |Greater L/S |
    Then User enter Bullion Trades in Limit Scope
      |Exclude Metals|
    Then User will input Delta
      |Delta|
      |Yes  |
    Then User will input Product family
      |Product Family   |
      | Cash            |
      | Volatility      |
      | Bullion         |
    Then User will input Exclude CLS from calculation
      |Exclude CLS|
      |Yes        |
    Then User clicks on Add Limit button
    Then User clicks on Next button
    And User validates the message
      |Delta and product family selection is invalid|
    Then User will input Product family
      |Product Family   |
      | Select All      |
    Then User clicks on Add Limit button
    Then User clicks on Save As Draft button
    Then User validates the message
      |Limit scope updated successfully|
    Then User clicks on edit icon
    Then User edit the Product family
      |Product Family   |
      | Cash            |
      | Volatility      |
      | Bullion         |
    And User click on save icon for limit line for DF
    Then User validates the message
      |Delta and product family selection is invalid|
    Then User clicks on Delete icon for limit line
    Then User clicks on Save As Draft button
    Then User validates the message
      |Limit scope updated successfully|

  @ResetData @4WayCopyReset
  Scenario: Verify that data is Reset for 4way - Copy limit scope
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                                      |
      |PB-1 Legal Entity Name        |Ace child entity_2                         |
      |Client-1 Legal Entity Name    |CITIC Capital China Partners III, L.P.     |
      |PB-2 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED      |
      |Client-2 Legal Entity Name    |OSTTRA INDIA SERVICES PRIVATE LIMITED      |
    And User click on delete button
    Then User validates the Document approved message
      |Document is deleted|