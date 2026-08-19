@LimitLine_NDF_Validations @Regression
@US=DMGS-7181

Feature: Validate Exclude NDF Clear Trades Checkbox for EDN

  @TC_01 @TC_02 @TC_03 @TC_05 @TC_06 @TC_07
  Scenario: Verify exclusion option is correctly enabled when limit scope include 'Cash' products and also validates on View as PDF screen.
        Given User resets DN document
      | docTypeId   |2bf00cd5-9056-41a1-a44d-5eb7a555010d |
      | pbLeiId     |254900SLCV8KI86BHL86                 |
      | ebLeiId     |984500FF08A0VDFA6976                 |
      | clientLeiId |549300ZLVED0VPNQPO73                 |
    Given User will go to Document screen
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name                  |
      | PB-1 Legal Entity Name       |
      | Client-1 Legal Entity Name   |
      | EB-1 Legal Entity Name       |
    Then User will click on Create new document
    Then User select document type,acting as
      | Document Type | Acting As |
      | DN            | PB        |
    And User select the LEIs
      | Prime Broker 1 | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | EB 1           | Osttra Group Ltd.                     |
      | Client 1       | 3G Fund, L.P.                        |
    Then User clicks on Next button
    Then User is on the all document screen
    And User clicks on Column Selection button
    And user will select Column Values on Document listing screen
      |Column Name                   |value                                 |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
      |EB-1 Legal Entity Name        |Osttra Group Ltd.                     |
      |Client-1 Legal Entity Name    |3G Fund, L.P.                         |
      |Document Status               |Draft                                 |
    Then User clicks on edit icon
    And User waits for 5 seconds
    And User clicks on Limit Scope
    And Verify NDF Cleared Trades checkbox is visible
    And Verify NDF Cleared Trades checkbox is disabled
    Then User enable the Limit line and validate the same
    Then User clicks on limit line edit icon and enters value
      |10000|
    Then User checks the NDF Cleared Trades checkbox
    Then User validates the message
      |To exclude FX NDF cleared utilization from credit lines|
    Then User clicks on Next button
    Then User validates the toast message
      |Limit scope updated successfully|
    Then User clicks on Preview & Submit tab
    Then User clicks on Limit Scope Tab in Final Preview
    And Verify NDF Cleared Trades checkbox is set to True in EDN Preview
    Then User clicks on view as PDF button
    And Verify NDF Cleared Trades checkbox is set to true for View as PDF

  @TC_04 @TC_06 @TC_07
  Scenario: Verify exclusion option is correctly disabled when limit scope doesn't include 'Cash' products and also validates on View as PDF screen.
    Given User resets DN document
      | docTypeId   |2bf00cd5-9056-41a1-a44d-5eb7a555010d |
      | pbLeiId     |254900SLCV8KI86BHL86                |
      | ebLeiId     |549300ZLVED0VPNQPO73                 |
      | clientLeiId |549300ZLVED0VPNQPO73                 |
    Given User is on the all document screen
    Then User will click on Create new document
    Then User select document type,acting as
      | Document Type | Acting As |
      | DN            | PB        |
    And User select the LEIs
      | Prime Broker 1 | OSTTRA INDIA SERVICES PRIVATE LIMITED |
      | EB 1           | 3G Fund, L.P.                    |
      | Client 1       | 3G Fund, L.P.                      |
    Then User clicks on Next button
    #Then User refreshes the document screen
    Then User is on the all document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value               |
      |PB-1 Legal Entity Name        |OSTTRA INDIA SERVICES PRIVATE LIMITED|
      |EB-1 Legal Entity Name        |3G Fund, L.P.       |
      |Client-1 Legal Entity Name    |3G Fund, L.P.       |
      |Document Status               |Draft               |
    Then User clicks on edit icon
    And User waits for 5 seconds
    And User clicks on Limit Scope
    And Verify NDF Cleared Trades checkbox is visible
    Then User checks the NDF Cleared Trades checkbox
    And Verify NDF Cleared Trades checkbox is disabled
    Then User enable the Limit line and validate the same
    Then User clicks on limit line edit icon and enters value
      |100|
    Then User clicks on Next button
    Then User validates the toast message
      |Limit scope updated successfully|
    Then User clicks on Preview & Submit tab
    Then User clicks on Limit Scope Tab in Final Preview
    And Verify NDF Cleared Trades checkbox is set to False
    Then User clicks on view as PDF button
    And Verify NDF Cleared Trades checkbox is set to False for View as PDF

  @TC-08 @TC-13 @TC-14
  Scenario: Verify that user is able to filter out DN’s by NDF trades using the query builder filter
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User selects the field operator and value
      |field                          |operator  |value |
      |Exclude NDF Cleared Trades     |=         |True  |
    Then User clicks on Apply
    And User waits for 3 seconds
    Then User clicks on document version ID on Dashboard
    And Verify NDF Cleared Trades checkbox is set to True in EDN Preview
    Then User clicks on cross icon
    And User waits for 3 seconds
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User selects the field operator and value
      |field                          |operator  |value  |
      |Exclude NDF Cleared Trades     |=         |False  |
    Then User clicks on Apply
    And User waits for 3 seconds
    Then User clicks on document version ID on Dashboard
    And Verify NDF Cleared Trades checkbox is set to False

  @TC_11
  Scenario: Verify that user validates NDF trades are included across credit limits when creating DN using copy functionality
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User performs multiple Add query block
      |field                       |operator|value        |condition|
      |Exclude NDF Cleared Trades  |=       |True         |AND      |
      |Document Type               |=       |DN           |AND      |
      |Document Status             |=       |Enforced     |null     |
    Then User clicks on Apply
    And User waits for 3 seconds
    Then User validates the Copy icon and clicks on it
    Then User select acting as
      | Acting As |
      | PB        |
    And User select the LEIs
      |Client 1         |Voorro B.V.  |
    Then User clicks on Next button
    Then User validates the toast message
      |Document copied successfully|
    Then User clicks on Preview & Submit tab
    Then User clicks on Limit Scope Tab in Final Preview
    And Verify NDF Cleared Trades checkbox is set to True in EDN Preview
    Then User clicks on view as PDF button
    And Verify NDF Cleared Trades checkbox is set to true for View as PDF

 @ResetData @TC_11
 Scenario: Deleting the above created DN using copy functionality - NDF trades are included
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User performs multiple Add query block
      |field                       |operator|value        |condition|
      |Exclude NDF Cleared Trades  |=       |True         |AND      |
      |Document Type               |=       |DN           |AND      |
      |Document Status             |=       |Draft        |AND      |
      |Client-1 Legal Entity Name  |=       |Voorro B.V.  |null     |
    Then User clicks on Apply
    And User waits for 3 seconds
    And User clicks on Delete icon DF
    And User waits for 1 seconds
    And Click on Yes button of popup
    Then User validates the message
     |Document is deleted|

  @TC_11
  Scenario: Verify that user validates NDF trades are excluded across credit limits when creating DN using copy functionality
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User performs multiple Add query block
      |field                       |operator|value        |condition|
      |Exclude NDF Cleared Trades  |=       |False        |AND      |
      |Document Type               |=       |DN           |AND      |
      |Document Status             |=       |Enforced     |null     |
    Then User clicks on Apply
    And User waits for 3 seconds
    Then User validates the Copy icon and clicks on it
    Then User select acting as
      | Acting As |
      | PB        |
    And User select the LEIs
      |Client 1         |Voorro B.V.  |
    Then User clicks on Next button
    Then User validates the toast message
      |Document copied successfully|
    Then User clicks on Preview & Submit tab
    Then User clicks on Limit Scope Tab in Final Preview
    And Verify NDF Cleared Trades checkbox is set to False
    Then User clicks on view as PDF button
    And Verify NDF Cleared Trades checkbox is set to False for View as PDF

  @ResetData @TC_11
  Scenario: Deleting the above created DN using copy functionality - NDF trades are excluded
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User performs multiple Add query block
      |field                       |operator|value        |condition|
      |Exclude NDF Cleared Trades  |=       |False        |AND      |
      |Document Type               |=       |DN           |AND      |
      |Document Status             |=       |Draft        |AND      |
      |Client-1 Legal Entity Name  |=       |Voorro B.V.  |null     |
    Then User clicks on Apply
    And User waits for 3 seconds
    And User clicks on Delete icon DF
    And User waits for 1 seconds
    And Click on Yes button of popup
    And User waits for 1 seconds
    Then User validates the message
      |Document is deleted|

  @TC_09
  Scenario: Verify that user validates NDF trades values across credit limits when comparing DN - Included
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User performs multiple Add query block
      |field                       |operator|value        |condition|
      |Exclude NDF Cleared Trades  |=       |True         |AND      |
      |Document Type               |=       |DN           |AND      |
      |Document Status             |=       |Draft        |null     |
    Then User clicks on Apply
    Then User clicks on compare button icon
    Then User validates text is visible
      |Text                       |
      |Version Compare            |
      |Exclude NDF Cleared Trades:|
      | True                      |

  @TC_09
  Scenario: Verify that user validates NDF trades values across credit limits when comparing DN - Excluded
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User performs multiple Add query block
      |field                       |operator|value        |condition|
      |Exclude NDF Cleared Trades  |=       |False        |AND      |
      |Document Type               |=       |DN           |AND      |
      |Document Status             |=       |Draft        |null     |
    Then User clicks on Apply
    Then User clicks on compare button icon
    Then User validates text is visible
      |Text                       |
      |Version Compare            |
      |Exclude NDF Cleared Trades:|
      |False                      |