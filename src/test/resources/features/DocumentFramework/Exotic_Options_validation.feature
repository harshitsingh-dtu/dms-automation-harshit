@Regression @Touchdirection_validation

@US=DMGS-7533
Feature: Exotic Options Touch Direction Validation

  @TC=01 @TC=02 @TC=03 @TC=04 @TC=05 @TC=06 @TC=07 @TC=08 @TC=09 @TC=10 @TC=11 @TC=12
  Scenario:Exotic Options Touch Direction Validation DF
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      | Column Name | value                                 |
      | PB Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | EB Name     | ABC ARBITRAGE                         |
    And user clicks on Document Edit icon
    And User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product                |
      | FX          | Exotic Options | Single Barrier Digital |
    And Click on + Add currencies
    And User will search for the currency and select them
      | currency list |
      | AED           |
      | CLF           |
    And User will click on submit
    And User clicks on Add Auth Line
    Then Clicks on ExpandAll button
    Then User selects the Touch direction
      | Touch Direction |
      | Up              |
    Then User clicks on Save As Draft button
    Then User validates the message
      | There is a mismatch between the specified Touch Direction’s and Contract Type’s |
    Then User selects the Contract type Input
      | Contract Type |
      | Put           |
    Then User clicks on Save As Draft button
    Then User validates the message
      | There is a mismatch between the specified Touch Direction’s and Contract Type’s |
    Then User selects the Touch direction
      | Touch Direction |
      | Down            |
    Then User Deselects the Touch direction
      | Touch Direction |
      | Up              |
    Then User Deselects the Contract type
      | Contract Type |
      | Put           |
    Then User clicks on Save As Draft button
    Then User validates the message
      | There is a mismatch between the specified Touch Direction’s and Contract Type’s |
    Then User selects the Contract type Input
      | Contract Type |
      | Call          |
    Then User clicks on Save As Draft button
    Then User validates the message
      | There is a mismatch between the specified Touch Direction’s and Contract Type’s |
    Then User selects the Contract type Input
      | Contract Type |
      | Put           |
    Then User selects the Touch direction
      | Touch Direction |
      | Up              |
    Then User clicks on Save As Draft button
    And User validates the message
      | Auth scope saved successfully |
    Then User deletes all the auth Lines
    Then User clicks on Save As Draft button
    And User validates the message
      | Auth scope saved successfully |
    And User validates No Lines are there

  @document_type=4-way @TC=14
  Scenario: Exotic Options Touch Direction Validation 4way
    Given User is on Document Page
    When User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name                |
      | PB-1 Legal Entity Name     |
      | PB-2 Legal Entity Name     |
      | Client-1 Legal Entity Name |
      | Client-2 Legal Entity Name |
    And user will select Column Values on Document listing screen
      | Column Name                | value                                  |
      | PB-1 Legal Entity Name     | OSTTRA INDIA SERVICES PRIVATE LIMITED  |
      | Client-1 Legal Entity Name | CITIC Capital China Partners III, L.P. |
      | PB-2 Legal Entity Name     | CITIC Capital China Partners III, L.P. |
      | Client-2 Legal Entity Name | OSTTRA INDIA SERVICES PRIVATE LIMITED  |
    And User deletes all the document if available
    When User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    Then User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1                        | Clients 1                              | Prime Broker 2                         | Clients 2                             |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED | CITIC Capital China Partners III, L.P. | CITIC Capital China Partners III, L.P. | OSTTRA INDIA SERVICES PRIVATE LIMITED |
    Then User clicks on Next button
    And User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product                |
      | FX          | Exotic Options | Single Barrier Digital |
    And User adds Currencies
    * User will input Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    And User clicks on Add Auth Line
    Then Clicks on ExpandAll button
    Then User selects the Touch direction
      | Touch Direction |
      | Up              |
    Then User clicks on Save As Draft button
    Then User validates the message
      | There is a mismatch between the specified Touch Direction’s and Contract Type’s |
    Then User selects the Contract type Input
      | Contract Type |
      | Put           |
    Then User clicks on Save As Draft button
    Then User validates the message
      | There is a mismatch between the specified Touch Direction’s and Contract Type’s |
    Then User selects the Touch direction
      | Touch Direction |
      | Down            |
    Then User Deselects the Touch direction
      | Touch Direction |
      | Up              |
    Then User Deselects the Contract type
      | Contract Type |
      | Put           |
    Then User clicks on Save As Draft button
    Then User validates the message
      | There is a mismatch between the specified Touch Direction’s and Contract Type’s |
    Then User selects the Contract type Input
      | Contract Type |
      | Call          |
    Then User clicks on Save As Draft button
    Then User validates the message
      | There is a mismatch between the specified Touch Direction’s and Contract Type’s |
    Then User selects the Contract type Input
      | Contract Type |
      | Put           |
    Then User selects the Touch direction
      | Touch Direction |
      | Up              |
    Then User clicks on Save As Draft button
    And User validates the message
      | Auth scope saved successfully |
    Then User deletes all the auth Lines
    Then User clicks on Save As Draft button
    And User validates the message
      | Auth scope saved successfully |
    And User validates No Lines are there
