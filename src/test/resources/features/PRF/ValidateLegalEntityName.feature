@PRF @document_type=4-way
@LegalEntityName

Feature: Renaming of 'LEI Name' changed to 'Legal Entity Name' : DMS-1420
  Scenario: Validate renaming on document column on

    Given User has logged in using the credentials
    When User is able to select Columns Selections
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

  Scenario:Validate renaming on approval group column
    Given User has logged in using the credentials
    When User is on Approval group screen
    Then User should be able to see  Group name Organisation Name, LEIS Name, Org Type, Number of Users, Created on and Action columns in the table


  Scenario:Validate renaming on approval matrix column
    Given User has logged in using the credentials
    When user is on approval matrix listing screen
    Then user will be able to see organization name, LEIs name, org type, doc type, created on, action

  Scenario: Verify renaming on add/edit query in documents.
    Given User is on Document Page
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the query name on Add Edit screen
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
