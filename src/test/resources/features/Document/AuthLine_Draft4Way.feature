@AuthLine_DraftEDN @Regression
@US=DMGS-6758

Feature: Validate the Draft 4Way Auth lines with FX cash Spot Tenor values

  @DMGS-6758 @TC-8392 @TC-8378 @TC-8382 @TC-8381 @TC-8392 @DMGS-9333 @TC_04 @ignore
  Scenario: Verify that For 4Way, the 'Calendar Days' tenors for FX Spot products allows to change the number of days up to the inherited calendar days limit
    Given User is on the all document screen
    Then User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name                |
      | PB-1 Legal Entity Name     |
      | EB-1 Legal Entity Name     |
      | Client-1 Legal Entity Name |
      | Document Status            |
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED                |
      |Client-1 Legal Entity Name    |CITIGROUP INC.       |
      |PB-2 Legal Entity Name        |CITIGROUP INC.       |
      |Client-2 Legal Entity Name    |3G Fund, L.P.        |
    Then User clicks on edit icon
    And User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Cash           | Spot    |
    And Click on + Add currencies
    And User will search for the currency and select them
      |currency list|
      |AED|
      |CLF|
    And User will submit the changes
    * User will select tenor in Auth Tenor
      | Auth Tenor         |
      | Calendar Days      |
    * User will input Auth Tenor value
      | Auth Value |
      | 100        |
    And User clicks on Add Auth Line
    Then User clicks on Save As Draft button
    And User validates the message
      |Auth scope saved successfully|
    Then User clicks on copy icon for lines to be copied
    Then User clicks on edit icon in Auth line
    Then User is able to deselect currencies
      |AED|
      |CLF|
    And User will search for the currency and select them
      |currency list|
      |AUD|
      |CAD|
    And User will submit the changes
    Then User enters the Tenor Type
      | Up-to-spot |
    Then User clicks on Save As Draft button
    And User validates the message
      |Auth scope saved successfully|
    Then User clicks on Preview & Submit tab
    And User clicks on Auth Scope Tab in Final Preview
    And User validates Auth Scope Data in Document Preview
      |Product          |Currencies     | Tenor                 |
      |FX Cash Spot     | AUD, CAD      | Up-to-spot            |
      |FX Cash Spot     | AED, CLF      | 100 Calendar Days     |
    And User clicks on view as PDF button
    And User validates Auth Scope Data in view as PDF
      |Product          |Currencies     | Tenor                 |
      |FX Cash Spot     | AUD, CAD      | Up-to-spot            |
      |FX Cash Spot     | AED, CLF      | 100 Calendar Days     |

    @TC-8382 @TC-8383 @TC-8386 @TC-8387 @ignore
    Scenario: Verify that For 4Way, the Calendar Days/Business Days tenors for FX Spot on Dashboard Preview and compare Screen
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
    |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED                |
    |Client-1 Legal Entity Name    |CITIGROUP INC.       |
    |PB-2 Legal Entity Name        |CITIGROUP INC.       |
    |Client-2 Legal Entity Name    |3G Fund, L.P.        |
    |Document Status               |Draft                |
    And User clicks on document version ID on Dashboard
    And User validates Auth Scope Data in view as PDF
    |Product          |Currencies     | Tenor                 |
    |FX Cash Spot     | AUD, CAD      | Up-to-spot            |
    |FX Cash Spot     | AED, CLF      | 100 Calendar Days     |
    Then User clicks on close button
    Then User clicks on compare button icon
    And User validates Auth Scope Data in view as PDF
      |Product          |Currencies     | Tenor                 |
      |FX Cash Spot     | AUD, CAD      | Up-to-spot            |
      |FX Cash Spot     | AED, CLF      | 100 Calendar Days     |

    @TC-8389 @TC-8390 @TC-8391 @ignore
    Scenario: Verify that For 4Way, Calendar Days/Business Days tenors for FX Spot in query filters
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User performs multiple Add query block
    |field                       |operator|value           |condition|
    |Client-2 Legal Entity Name  |=       |3G Fund, L.P.   |AND      |
    |PB-2 Legal Entity Name      |=       |CITIGROUP INC.  |AND      |
    |Document Type               |=       |4 Way           |AND      |
    |Tenor                       |=       |Up-to-spot      |AND      |
    |Tenor                       |=       |Calendar Days   |null     |
    Then User clicks on Apply
    And User waits for 3 seconds
    And User clicks on document version ID on Dashboard
    And User validates Auth Scope Data in view as PDF
      |Product          |Currencies     | Tenor                 |
      |FX Cash Spot     | AUD, CAD      | Up-to-spot            |
      |FX Cash Spot     | AED, CLF      | 100 Calendar Days     |

    @TC-8392 @ignore
    Scenario: Verify that For DN, Calendar Days/Business Days tenors for FX Spot in advance filters
    Given User is on the all document screen
    And User will click on Apply More Filters
    And User will be redirected to Advance Filters Screen
    Then User enters Auth Scope values in Advance filters
    |Product Family|Product    |Tenor Value|Tenor         |
    |Cash          |Spot       |100        |Calendar Days |
    Then User clicks on Preview of DF
    And User validates Auth Scope Data in view as PDF
      |Product          |Currencies     | Tenor                 |
      |FX Cash Spot     | AUD, CAD      | Up-to-spot            |
      |FX Cash Spot     | AED, CLF      | 100 Calendar Days     |

  @DMGS-7478 @TC=02 @TC=03 @TC=06 @TC=09  @ignore
  Scenario: Verify the Product group merging logic for Auth line - 4Way
    Given User is on the all document screen
    Then User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name                |
      | PB-1 Legal Entity Name     |
      | EB-1 Legal Entity Name     |
      | Client-1 Legal Entity Name |
      | Document Status            |
    And user will select Column Values on Document listing screen
      |Column Name                   |value                                  |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED    |
      |Client-1 Legal Entity Name    |CITIGROUP INC.                           |
      |PB-2 Legal Entity Name        |CITIGROUP INC.                           |
      |Client-2 Legal Entity Name    |3G Fund, L.P.                            |
      |Document Status               |Draft                                    |
    Then User clicks on edit icon
    And User clicks on Auth Scope Tab
    Then User deletes all the auth Lines if available
    * User will select all the visible Auth Product Groups
      | Auth Product Group     |
      | Test_Automation_7478   |
    And User adds Currencies
    * User will input Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    And User clicks on Add Auth Line
    Then User waits for 2 seconds
    Then User clicks on Expand Icon for "FX Vanilla Options Vanilla Option" for 4Way
    Then User validates the below attribute is selected
      |Attributes     |
      |Deliverable    |
      |Non Deliverable|
    Then User validates the below attribute is NOT selected
      |Attributes     |
      |Call           |
      |Put            |
    Then User clicks on Expand Icon for "FX Vanilla Options Vanilla Option" for 4Way
    Then User clicks on Expand Icon for "FX Exotic Options Single Barrier Digital" for 4Way
    Then User validates the below attribute is NOT selected
      |Attributes     |
      |Call           |
      |Put            |
      |Up             |
      |Down           |
    Then User clicks on Expand Icon for "FX Exotic Options Single Barrier Digital" for 4Way
    Then User clicks on Expand Icon for "FX Exotic Options One touch" for 4Way
    Then User validates the below attribute is selected
      |Attributes         |
      |Up                 |
      |Down               |
      |Call               |
      |No Barrier         |
      |Knock-Out          |
      |Reverse-Knock-Out  |

  @DMGS-7478 @TC=02 @TC=03 @TC=06 @TC=09 @ignore
  Scenario: Verify the Product group's selection limit
    Given User is on the all document screen
    Then User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name                |
      | PB-1 Legal Entity Name     |
      | EB-1 Legal Entity Name     |
      | Client-1 Legal Entity Name |
      | Document Status            |
    And user will select Column Values on Document listing screen
      |Column Name                   |value                                  |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED    |
      |Client-1 Legal Entity Name    |CITIGROUP INC.                           |
      |PB-2 Legal Entity Name        |CITIGROUP INC.                           |
      |Client-2 Legal Entity Name    |3G Fund, L.P.                            |
      |Document Status               |Draft                                    |
    Then User clicks on edit icon
    And User clicks on Auth Scope Tab
    Then User validates the Product group selection limit