@Regression @ValidatingLimitValueFormat @US=DMGS-7414


Feature: Validating Limit number formatting

  @TC01 @TC02
  Scenario:  Verify the limit number formatting for DN
    Given User is on the all document screen
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | DN            | PB        |
    And User select the LEIs
      | Prime Broker 1 | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | EB 1           | 3G Fund, L.P.                         |
      | Client 1       | 3G Fund, L.P.                         |
    Then User clicks on Next button
    Then User clicks on Limit Scope
    Then User enable the Limit line and validate the same
    Then User clicks on limit line edit icon and enters value
      | 999999999999999 |
    And User clicks on Save As Draft button
    Then User validates the message
      | Limit scope updated successfully |
    Then User clicks on Cancel button
    Then User Click on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name                |
      | PB-1 Legal Entity Name     |
      | EB-1 Legal Entity Name     |
      | Client-1 Legal Entity Name |
    And user will select Column Values on Document listing screen
      | Column Name                | value                                 |
      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | EB-1 Legal Entity Name     | 3G Fund, L.P.                         |
      | Client-1 Legal Entity Name | 3G Fund, L.P.                         |
      | Document Status            | Draft                                 |
    And User clicks on Preview of Document
    Then User validates the limit value in the limit line in Pdf
      | limit value           |
      | $ 999,999,999,999,999 |
    And User clicks on close button
    And User click on delete button
    Then User validates the Document approved message
      | Document is deleted |

  @documentType=4way
  Scenario:  Verify the limit number formatting for 4 way doc
    Given User is on the all document screen
    Then User Click on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name                |
      | PB-1 Legal Entity Name     |
      | Client-1 Legal Entity Name |
      | PB-2 Legal Entity Name     |
      | Client-2 Legal Entity Name |
    And user will select Column Values on Document listing screen
      | Column Name                | value                                  |
      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED  |
      | Client-1 Legal Entity Name | OSTTRA INDIA SERVICES PRIVATE LIMITED  |
      | PB-2 Legal Entity Name     | CITIC Capital China Partners III, L.P. |
      | Client-2 Legal Entity Name | CITIC Capital China Partners III, L.P. |
    Then User clicks on edit icon
    Then User waits for 5 seconds
    And User clicks on Limit Scope
    And User will input Calculation Type
      | Calculation Type |
      | DSL              |
    And User will input Limit Value
      | Limit Value     |
      | 999999999999999 |
    And User will input Netting Type
      | Netting Type |
      | Greater L/S  |
    Then User enter Bullion Trades in Limit Scope
      | Exclude Metals |
    Then User will input Delta
      | Delta |
      | Yes   |
    Then User will input Product family
      | Product Family |
      | Select All     |
    Then User will input Exclude CLS from calculation
      | Exclude CLS |
      | Yes         |
    Then User clicks on Add Limit button
    Then User clicks on Next button
    And User validates the message
      | Limit scope updated successfully |
    Then User clicks on Cancel button
    And user will select Column Values on Document listing screen
      | Column Name                | value                                  |
      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED  |
      | Client-1 Legal Entity Name | OSTTRA INDIA SERVICES PRIVATE LIMITED  |
      | PB-2 Legal Entity Name     | CITIC Capital China Partners III, L.P. |
      | Client-2 Legal Entity Name | CITIC Capital China Partners III, L.P. |
    And User clicks on Preview of Document
    Then User validates the limit value in the limit line in Pdf
      | limit value           |
      | $ 999,999,999,999,999 |
    And User clicks on close button
    Then User clicks on edit icon
    And User clicks on Limit Scope
    And User deletes all the Limit Lines
    And User clicks on Save As Draft button
    And User clicks on Cancel button
