@AuthScopeValidates @DF_DNIntegration @Regression
@Fixed
@US=DMGS-3207 @US=DMGS-3303 @US=DMGS-3213 @US=DMGS-3806

Feature: Edit/Copy/Delete Auth Lines in an EDN

@TC=6861 @TC=6862 @TC=6863
  Scenario: Validate that User is able to copy/delete the Auth Line in EDN
  Given User is on the all document screen
    And User clicks on Column Selection button
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name    |
      | PB-1 Legal Entity Name  |
      | Client-1 Legal Entity Name   |
      | EB-1 Legal Entity Name     |
    And user will select Column Values on Document listing screen
      |Column Name                   |value               |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |EB-1 Legal Entity Name        |3G Fund, L.P.       |
      |Client-1 Legal Entity Name    |3G Fund, L.P.       |
      |Document Status               |Draft               |
    Then User clicks on edit icon
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Bullion        | Bullion Vanilla Options|
    And User clicks on Add Auth Line
    Then User enables all Auth Lines
    Then User clicks on copy icon for lines to be copied
    Then User validates Auth line is copied and disabled
    Then User enables all Auth Lines
    And User will edit Auth Tenor value
      | 8         |
    Then User clicks on Save As Draft button
    Then User validates the message
      |Duplicate authorization lines for Bullion Bullion Vanilla Options products. |
    Then User deletes the copied line and validate the same

@TC=6864 @TC=6865 @TC=6869 @TC=6989 @TC=6988 @TC=6977 @TC=7284 @TC=7026 @TC=7033
  Scenario: Validate that User is able to edit the copied Auth Line in EDN
    Given User is on the all document screen
    And User clicks on Column Selection button
    And user will select Column Values on Document listing screen
      |Column Name                   |value               |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |EB-1 Legal Entity Name        |3G Fund, L.P.       |
      |Client-1 Legal Entity Name    |3G Fund, L.P.       |
      |Document Status               |Draft               |
    Then User clicks on edit icon
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Bullion        | Bullion Vanilla Options|
    And User clicks on Add Auth Line
    Then User enables all Auth Lines
    Then User clicks on copy icon for lines to be copied
    Then User edits the currency for the Auth line
    And User validates the Deliverable, Non-Deliverable are displayed
    And User will remove the currency after searching them
      |remove currency list|
      |XPD|
      |XAG|
    And User will submit the changes
    Then User enables all Auth Lines
    Then User edit currency for the copied line
    And User will remove the currency after searching them
      |remove currency list|
      |XPT|
      |XAU|
    And User will submit the changes
    Then User clicks on Save As Draft button
    Then User validates the message
      |Auth scope saved successfully|
    Then User deletes all the auth Lines
    Then User clicks on Save As Draft button
    Then User validates the message
      |Auth scope saved successfully|
    Then User Final Preview & Submit the Document
    Then User checks if Legal Name changes pop-up appears ignore it
    Then User validates the message
      |Auth Scope can not be empty.|

  @TC=6978 @TC=6980 @TC=6981
  Scenario: Validate that User validates the Deliverable & Non-Deliverable messages
    Given User is on the all document screen
    And User clicks on Column Selection button
    And user will select Column Values on Document listing screen
      |Column Name                   |value               |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |EB-1 Legal Entity Name        |3G Fund, L.P.       |
      |Client-1 Legal Entity Name    |3G Fund, L.P.       |
      |Document Status               |Draft               |
    Then User clicks on edit icon
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Exotic Options | Asian  |
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Exotic Options | Double Barrier  |
    And User clicks on Add Auth Line
    Then User enables all Auth Lines
    Then Clicks on ExpandAll button
    Then User selects the Settlement type
    |Non Deliverable|
    Then User clicks on Save As Draft button
    Then User validates the message
      |There is a mismatch in settlement type and selected currencies in product group|
    Then User selects the Settlement type
      |Non Deliverable|
    Then User selects the Settlement type
      |Deliverable|
    Then User clicks on Save As Draft button
    Then User validates the message
      |There is a mismatch in settlement type and selected currencies in product group|

