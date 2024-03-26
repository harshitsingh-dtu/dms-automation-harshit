@smoke @platformservice
@TC-1576
@document_type=4-way

Feature: Validations of Platform services workflows

  Scenario:User is able to reach Parent Organisations Page
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Parent Organisations
    And Verifies the Parent Organisations Page

  Scenario:User is able to reach Legacy Organisations Page
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Legacy Organisations
    And Verifies the Legacy Organisations Page

  Scenario:User is able to reach Legacy Users Page
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Legacy Users
    And Verifies the Legacy Users Page

  Scenario: User is able to reach Legal Entity screen
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Legal Entities
    Then User redirects to the Legal Entity screen

  Scenario: User is able to reach PLatform Users screen
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Platform users
    Then User redirects to the Platform users screen