@smoke
@document_type=3-way
@half2
Feature: Verify that user is should be able to view and apply changes in a USP rider to the associated documents through the document listing screen.

  @TC-2403 @Test
  Scenario: Validate that USP status filter visible in column selection
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to see inside the filter
      |Column Name|
      |USP Rider Status|


    @TC-2404
    Scenario: Validate user able to selectdeselect USP status filter visible in column selection
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to select and deselect for checkbox
      |Column Name|
      |USP Rider Status|

  @TC-2405
  Scenario: Validate user is able to apply USP status filter
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|

    @TC-2578
  Scenario: Validate data items of USP status filter
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |

  @TC-2579
  Scenario: Validate USP status filter functionality
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |Up To Date|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|Up To Date|
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |N/A       |
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|N/A|


    @TC-2580
  Scenario: Validate prominent message is visible for USP Rider in Document preview for Document Status Enforced or Draft only
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
      |Draft|
    Then User will click on Document version id and able to see Document Preview screen
    And User will able to see prominent Message and View button

  @TC-2581
  Scenario: Validate prominent message is NOT visible for Document status other than EnforcedDraft
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    When User will select Document Status filter other than Enforced and Draft
    Then User will click on Document version id and able to see Document Preview screen
    And User will not be able to see prominent Message and View button

  @TC-2582
  Scenario: Validate prominent message is NOT visible for USP status Up To Date and NA
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |Up To Date|
    Then User will click on Document version id and able to see Document Preview screen
    And User will not be able to see prominent Message and View button
    Then User navigate back to listing screen and Select NA for USP Rider filter
      |USP Rider|
      |N/A|
    And User will click on Document version id and able to see Document Preview screen
    And User will not be able to see prominent Message and View button


  @TC-2583
  Scenario: Validate comparison window opens for USP Rider in Document preview
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
      |Draft|
    And User will click on Document version id and able to see Document Preview screen
    Then User will able to see prominent Message and View button
    And User will Click on View button and able to see respective information on Comparision window
    Then User will Click on Close button and comparision window should be close and user will be on preview screen

  @TC-2584
  Scenario: Validate Popup is visible when USP Status= New Update for edit Documents
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button then able to see popup for updated USP Rider
      |Action type|
      |Edit Documents|
    Then User will Re-direct back to listing screen
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Draft|
    Then User will Click on EditButton and redirect to Edit Screen and able to see popup for updated USP Rider


  @TC-2585
  Scenario: Validate Popup elements visible when USP Status New Update for edit Documents
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button then able to see popup with all the element for updated USP Rider
      |Action type|
      |Edit Documents|
    Then User will Re-direct back to listing screen
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Draft|
    Then User will Click on EditButton and redirect to Edit Screen and able to see popup with all the element for updated USP Rider


  @TC-2586
  Scenario: Validate Popup is NOT visible when USP Status  Up To Update for edit Documents
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |Up To Date|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|Up To Date|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button then not able to see popup for updated USP Rider
      |Action type|
      |Edit Documents|
    Then User will Re-direct back to listing screen
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |Up To Date|
    When user will select value for Document Status filter value
      |Document Status|
      |Draft|
    Then User will Click on EditButton and redirect to Edit Screen and not able to see popup for updated USP Rider


  @TC-2587
  Scenario: Validate Popup is NOT visible when USP Status  NA for edit Documents
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |N/A|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|N/A|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button then not able to see popup for updated USP Rider
      |Action type|
      |Edit Documents|
    Then User will Re-direct back to listing screen
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |N/A|
    When user will select value for Document Status filter value
      |Document Status|
      |Draft|
    Then User will Click on EditButton and redirect to Edit Screen and not able to see popup for updated USP Rider


  @TC-2589
  Scenario: Validate Verify Popup is NOT visible when USP Status= New Update for actions other than edit Documents
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type other then Edit Document, Click on submit Button then not able to see popup for updated USP Rider


  @TC-2590
  Scenario: Validate Popup functionality when No button is clicked for Enforced Document
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button then able to see popup with all the element for updated USP Rider
      |Action type|
      |Edit Documents|
    Then User will Click on No button on USP Rider Update POPUP and Redirected to Approval WorkFlow Screen


  @TC-2591
  Scenario: Validate USP Rider tab when No button is clicked on pop-up for Enforced Document
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button then able to see popup with all the element for updated USP Rider
      |Action type|
      |Edit Documents|
    Then User will Click on No button on USP Rider Update POPUP and Redirected to Approval WorkFlow Screen
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User able to see atleast one highlighted New Update available link text correspondence USP Rider


  @TC-2592
  Scenario: Validate Popup functionality when No button is clicked for Draft Document
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Draft|
    Then User will Click on EditButton and redirect to Edit Screen and able to see popup with all the element for updated USP Rider
    Then User will Click on No button on USP Rider Update POPUP and Redirected to Approval WorkFlow Screen


  @TC-2593
  Scenario: Validate USP Rider tab when No button is clicked on pop-up for Draft Document
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Draft|
    Then User will Click on EditButton and redirect to Edit Screen and able to see popup with all the element for updated USP Rider
    Then User will Click on No button on USP Rider Update POPUP and Redirected to Approval WorkFlow Screen
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User able to see atleast one highlighted New Update available link text correspondence USP Rider


  @TC-2594
  Scenario: Validate Popup functionality when Yes button is clicked  for Enforced Document
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button then able to see popup with all the element for updated USP Rider
      |Action type|
      |Edit Documents|
    Then User will Click on yes button on USP Rider Update POPUP and Redirected to Comparison Window
    And User will able to see all the correspondence information and buttons on Version Compare screen


  @TC-2595
  Scenario: Validate Popup functionality when Yes button is clicked  for Draft Document
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Draft|
    Then User will Click on EditButton and redirect to Edit Screen and able to see popup with all the element for updated USP Rider
    Then User will Click on yes button on USP Rider Update POPUP and Redirected to Comparison Window
    And User will able to see all the correspondence information and buttons on Version Compare screen


  @TC-2596
  Scenario: Validate User is able to update USP Rider  (for Enforced Document)
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button then able to see popup with all the element for updated USP Rider
      |Action type|
      |Edit Documents|
    Then User will Click on yes button on USP Rider Update POPUP and Redirected to Comparison Window
    And User will able to see all the correspondence information and buttons on Version Compare screen
    Then User will Click on Apply Update button and able to Success Message Document Version Update


  @TC-2597
  Scenario: Validate User is able to update USP Rider template from USP Rider tab for Enforced Document
    Given User is on the all document screen
    And User Click on Column Selection button
    Then User will search for USP Rider column and able to apply and able to see applied column on Listing Screen
      |Column Name|
      |USP Rider Status|
    And User will enter data in USP Rider filter able to see correspondence filtered result
      |USP Rider|
      |New Update|
      |Up To Date|
      |N/A       |
    Then User will enter data in USP Rider filter on Document Listing screen
      |USP Rider|
      |New Update|
    And User will able to see Selected field and Value for Respective field
      |field| value|
      |USP Rider Status|New Update|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button then able to see popup with all the element for updated USP Rider
      |Action type|
      |Edit Documents|
    Then User will Click on No button on USP Rider Update POPUP and Redirected to Approval WorkFlow Screen
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User able to see atleast one highlighted New Update available link text correspondence USP Rider
    And User will Click on New highlighted new Update LinkText then Verison Compare window should be open
    Then User will Click on Apply Update button and able to Success Message Document Version Update
