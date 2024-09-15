@PRF @document_type=4-way
@LegalEntityName

Feature: Renaming of 'LEI Name' changed to 'Legal Entity Name' : DMS-1420

  @TC-2495,2498
  Scenario: Validate renaming on document column on
    Given User has logged in using the credentials
    When User clicks on Column Selection button
    And User Enter the required column to be selected
      |PB-1 Legal Entity Name|
      |PB-2 Legal Entity Name|
      |Client-1 Legal Entity Name|
      |Client-2 Legal Entity Name|
    Then User verifies the same column in the document screen
      |PB-1 Legal Entity Name|
      |PB-2 Legal Entity Name|
      |Client-1 Legal Entity Name|
      |Client-2 Legal Entity Name|

  @TC-2496
  Scenario:Validate renaming on approval group column
    Given User has logged in using the credentials
    When User is on Approval group screen
    Then User should be able to see headers of approval Group table

@TC-2497
  Scenario:Validate renaming on approval matrix column
    Given User has logged in using the credentials
    When user is on approval matrix listing screen
    Then user will be able to see organization name, LEIs name, org type, doc type, created on, action

  @TC-2499
  Scenario: Verify renaming on add/edit query in documents.
    Given User is on Document Page
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the unique query name on Add Edit screen
      |query name|
      |auto_test_13th|
    And User clicks on Add query block
    And User selects the field operator and value
      |field|operator|value|
      |PB1 Legal Entity Name|= |FCMB GROUP PLC|
    And User selects the field operator and value
      |field|operator|value|
      |PB2 Legal Entity Name|= |FCMB GROUP PLC|
    And User selects the field operator and value
      |field|operator|value|
      |Client1 Legal Entity Name|= |FCMB GROUP PLC|
    And User selects the field operator and value
      |field|operator|value|
      |Client2 Legal Entity Name|= |FCMB GROUP PLC|
