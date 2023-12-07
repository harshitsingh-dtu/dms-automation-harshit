@smoke
Feature: Validation of Legal Users functionality for platform services
  Background: redirecting to legal Users screen
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Legacy Users
    And Verifies the Legacy Users Page

  Scenario: User is able to see all the elements on the legal Users listing screen
    Given Verifies the Legacy Users Page
    Then User is able to see search by user name or email on the legal Users listing screen
    And User is able to see filter legacy orgs on the legal Users listing screen
    And User is able to see filter legacy org types on the legal Users listing screen
    And User is able to see filter applications on the legal Users listing screen
    And User is able to see filter status on the legal Users listing screen
    And User is able to see all the elements on the legal users listing screen

  Scenario: User is able to click on the view details button on the legal users listing screen
    Given Verifies the Legacy Users Page
    And User is able to see view details button on the legal users listing screen
    Then User will click view details button on the legal users listing screen

  Scenario:User is able to see all the elements in the View details screen on the legal users listing screen
    Given Verifies the Legacy Users Page
    And User will click view details button on the legal users listing screen
    Then User is able to see legacy user information on the legal users view details screen
    And User is able to see Parent user details on the legal users view details screen
    And User is able to see legacy organisation details on the legal users view details screen
