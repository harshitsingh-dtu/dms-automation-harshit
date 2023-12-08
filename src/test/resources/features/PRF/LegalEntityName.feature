@PRF
@BrowserLaunch

Feature: Renaming of 'LEI Name' changed to 'Legal Entity Name'
  Scenario: Validate renaming on document column on

    Given User has logged in using the credentials
    When User is able to select Columns Selections
    And User Enter the required column to be selected
      | PB-1 LEI Name     |
      | PB-2 LEI Name     |
      | Client-1 LEI Name |
      | Client-2 LEI Name |
      | EB-1 LEI Name     |
    Then User verifies the same column in the document screen
      | PB-1 Legal Entity Name  |
      | PB-2 Legal Entity Name  |
      | Client-1 Legal Entity Name|
      | Client-2 Legal Entity Name|
      |EB-1 Legal Entity Name|

  Scenario:Validate renaming on approval group column
    Given User is on Approval group screen
    Then User should be able to see  Group name Organisation Name, Legal entity Name, Org Type, Number of Users, Created on and Action columns in the table


  Scenario:Validate renaming on approval matrix column
    Given user is on approval matrix listing screen
    Then user will be able to see organization name, Legal Entity name, org type, doc type, created on, action


