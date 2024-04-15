@smoke
@document_type=4-way
Feature: Validation of Legacy organisations functionality for platform services
  Background: User redirects to legacy organisation screen
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Legacy Organisations
    And Verifies the Legacy Organisations Page


  Scenario: User is able to see all the elements on the legal organisations listing screen
    Given Verifies the Legacy Organisations Page
    Then User is able to see all the columns on the legal organisations listing screen
    And User is able to see search using Legacy organisation name on the legal organisations listing screen
    And User can see filter using org types on the legal organisations listing screen
    And User can see filter using source applications on the legal organisations listing screen
    And User can see filter using parent orgs on the legal organisations listing screen
    And User can see filter using date on the legal organisations listing screen
    And User can see download button on the legal organisations listing screen
    And User can see view details button on the legal organisations listing screen


  Scenario: User is able to use search functionality on the legal organisations listing screen
    Given Verifies the Legacy Organisations Page
    Then User types into search using Legacy organisation name on the legal organisations listing screen
      |search|
      |360 Bank of Tokyo-Mitsubishi|


  Scenario: User is able to use the org types filter
    Given Verifies the Legacy Organisations Page
    When User types into orgs type filter on the legal organisations listing screen
      |filter|
      |client |


  Scenario: User is able to use the source application filter
    Given Verifies the Legacy Organisations Page
    When User types into source application filter on the legal organisations listing screen
      |filter|
      |CFD|

  Scenario: User is able to use the parent orgs filter
    Given Verifies the Legacy Organisations Page
    When User types into parent orgs filter on the legal organisations listing screen
      |filter|
      |Parent not mapped|

  Scenario: User is able to click on the view details button on the legal organisations listing screen
    Given Verifies the Legacy Organisations Page
    And User is able to see view details button on the legal organisations listing screen
    Then User will click view details button on the legal organisations listing screen


  Scenario: User is able to see all the elements in the View details screen on the legal organisations listing screen
    Given Verifies the Legacy Organisations Page
    And User will click view details button on the legal organisations listing screen
    Then User is able to see legacy organisation information on the legal organisations view details screen
    And User is able to see Parent org information on the legal organisations view details screen
    And User is able to see legacy users information on the legal organisations view details screen

  Scenario: Verify map parent functionality on the legal organisations listing screen
    Given Verifies the Legacy Organisations Page
    When User types into search using Legacy organisation name on the legal organisations listing screen
      |search|
      |0230-00-UA100577PB|
    And User clicks on map parent button on the legal organisations listing screen
    And User types into Search Parent Org Legal Entity on the next screen
      | Search Parent Org / Legal Entity |
      |PARETURN ABSOLUTE CREDIT|
    And User clicks on search button
    And User will click on select as parent button
    Then User will give confirmation for selecting parent
    And User will select the Legacy users
      |users|
      |citigroup|
    And user will click next button
    And User will click on submit button after viewing user details