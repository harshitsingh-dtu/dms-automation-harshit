@PRF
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


