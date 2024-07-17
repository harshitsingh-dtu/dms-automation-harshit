@PulseCheck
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

  Scenario: User is able to use the org types filter
    Given Verifies the Legacy Organisations Page
    When User types into orgs type filter on the legal organisations listing screen
      |filter|
      |client |

  Scenario: User is able to see all the elements in the View details screen on the legal organisations listing screen
    Given Verifies the Legacy Organisations Page
    And User will click view details button on the legal organisations listing screen
    Then User is able to see legacy organisation information on the legal organisations view details screen
    And User is able to see Parent org information on the legal organisations view details screen
    And User is able to see legacy users information on the legal organisations view details screen

