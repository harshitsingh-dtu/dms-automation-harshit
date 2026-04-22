@AuthLine_DraftEDN @Regression
@US=DMGS-6758 @US=DMGS-7848

Feature: Validate the Draft EDN Auth lines with FX cash Spot Tenor values

  @DMGS-6758 @TC-8373 @TC-8374 @TC-8375 @TC-8376 @TC-8379 @ignored
    Scenario: Verify that For DN, the 'Calendar Days' tenors for FX Spot products allows to change the number of days up to the inherited calendar days limit
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
    |Column Name                   |value                                 |
    |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
    |EB-1 Legal Entity Name        |3G Fund, L.P.                         |
    |Client-1 Legal Entity Name    |3G Fund, L.P.                         |
    |Document Status               |Draft                                 |
    Then User clicks on edit icon
    And User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
    | Asset Class | Product Family | Product |
    | FX          | Cash           | Spot |
    Then User enables all Auth Lines
    Then User validates the disabled Tenor type for Spot only
    Then User validated the Tenor values for Auth line
    |Family        |Tenor | Tenor Type    |
    |FX Cash Spot  |365   | Calendar Days |
    Then User validates the values in Tenor drop-down for Spot only
    Then User enter Tenor Value
    |367|
    Then User clicks on Save As Draft button
    And User validates the message
    |Invalid value in tenor|
    Then User enter Tenor Value
    |364|
    Then User clicks on Save As Draft button
    And User validates the message
    |Auth scope saved successfully|
    Then User enter Tenor Value
    |367|
    Then User enters the Tenor Type
    | Business Days |
    And User validates the message
    |Invalid value in tenor|
    Then User enter Tenor Value
    |364|
    And User validates the message
    |Auth scope saved successfully|

    @TC-8382 @TC-8383 @ignored
    Scenario: Verify that For DN, the Calendar Days/Business Days tenors for FX Spot on Preview and Edit Screen
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
    |Column Name                   |value                                 |
    |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
    |EB-1 Legal Entity Name        |3G Fund, L.P.                         |
    |Client-1 Legal Entity Name    |3G Fund, L.P.                         |
    |Document Status               |Draft                                 |
    Then User clicks on edit icon
    Then User clicks on Preview & Submit tab
    And User clicks on Auth Scope Tab in Final Preview
    And User validates Auth Scope Data in Document Preview
    |Product          |Currencies     | Tenor                 |
    |FX Cash Spot     | AED, AOA      | Spot-only             |
    |FX Cash Spot     | COP, CRC      | 364 Business Days     |
    And User clicks on view as PDF button
    And User validates Auth Scope Data in view as PDF
    |Product          |Currencies     | Tenor                 |
    |FX Cash Spot     | AED, AOA      | Spot-only             |
    |FX Cash Spot     | COP, CRC      | 364 Business Days     |

    @TC-8382 @TC-8383 @TC-8386 @TC-8387 @TC-8384 @ignored
    Scenario: Verify that For DN, the Calendar Days/Business Days tenors for FX Spot on Dashboard Preview and compare Screen
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
    |Column Name                   |value                                 |
    |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
    |EB-1 Legal Entity Name        |3G Fund, L.P.                         |
    |Client-1 Legal Entity Name    |3G Fund, L.P.                         |
    |Document Status               |Draft                                 |
    And User clicks on document version ID on Dashboard
    And User validates Auth Scope Data in view as PDF
    |Product          |Currencies     | Tenor                 |
    |FX Cash Spot     | AED, AOA      | Spot-only             |
    |FX Cash Spot     | COP, CRC      | 364 Business Days     |
    Then User clicks on close button
    Then User clicks on compare button icon
    And User validates Auth Scope Data in view as PDF
    |Product          |Currencies     | Tenor                 |
    |FX Cash Spot     | AED, AOA      | Spot-only             |
    |FX Cash Spot     | COP, CRC      | 364 Business Days     |

    @TC-8389 @TC-8390 @TC-8391 @ignored
    Scenario: Verify that For DN, Calendar Days/Business Days tenors for FX Spot in query filters
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User performs multiple Add query block
    |field                       |operator|value           |condition|
    |EB-1 Legal Entity Name      |=       |3G Fund, L.P.   |AND      |
    |Document Type               |=       |DN              |AND      |
    |Tenor                       |=       |Spot-only       |AND      |
    |Tenor                       |=       |Business Days   |null     |
    Then User clicks on Apply
    And User waits for 3 seconds
    And User clicks on document version ID on Dashboard
    And User validates Auth Scope Data in view as PDF
    |Product          |Currencies     | Tenor                 |
    |FX Cash Spot     | AED, AOA      | Spot-only             |
    |FX Cash Spot     | COP, CRC      | 364 Business Days     |

    @TC-8392 @ignored
    Scenario: Verify that For DN, Calendar Days/Business Days tenors for FX Spot in advance filters
    Given User is on the all document screen
    And User will click on Apply More Filters
    And User will be redirected to Advance Filters Screen
    Then User enters Auth Scope values in Advance filters
    |Product Family|Product    |Tenor Value|Tenor         |
    |Cash          |Spot       |364        |Business Days |
    Then User clicks on Preview of DF
    And User validates Auth Scope Data in view as PDF
    |Product          |Currencies     | Tenor                 |
    |FX Cash Spot     | AED, AOA      | Spot-only             |
    |FX Cash Spot     | COP, CRC      | 364 Business Days     |

    @ResettingData @DMGS-6758 @ignored
    Scenario: Resetting the data
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
    |Column Name                   |value                                 |
    |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
    |EB-1 Legal Entity Name        |3G Fund, L.P.                         |
    |Client-1 Legal Entity Name    |3G Fund, L.P.                         |
    |Document Status               |Draft                                 |
    Then User clicks on edit icon
    And User clicks on Auth Scope Tab
    Then User deletes all the auth Lines
    Then User clicks on Save As Draft button
    And User validates No Lines are there

  @DMGS-7484 @TC=10 @TC=04 @ignored
  Scenario: Verify Product Group Selection is not available for EDN
    Given User is on the all document screen
    And User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name    |
      | PB-1 Legal Entity Name  |
      | Client-1 Legal Entity Name   |
      | EB-1 Legal Entity Name     |
    And user will select Column Values on Document listing screen
      |Column Name                   |value                                 |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |EB-1 Legal Entity Name        |3G Fund, L.P.                         |
      |Client-1 Legal Entity Name    |3G Fund, L.P.                         |
      |Document Status               |Draft                                 |
    Then User clicks on edit icon
    And User clicks on Auth Scope Tab
    And User Validates Product group dropdown should not be there