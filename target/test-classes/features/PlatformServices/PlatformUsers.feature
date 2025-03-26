@smoke
@document_type=4-way

Feature: Validation of Platform Users functionality for platform services

  Background: user reaches platform user screen
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Platform users
    Then User redirects to the Platform users screen

  Scenario:User is able to see all the elements on the Platform Users listing screen
    Given User redirects to the Platform users screen
    Then User is able to see search by user email on the Platform Users listing screen
    And User is able to see filter parent orgs on the Platform Users listing screen
    And User is able to see filter last updated by on the Platform Users listing screen
    And User is able to see filter date on the Platform Users listing screen
    And User is able to see filter password status on the Platform Users listing screen
    And User is able to see filter status on the Platform Users listing screen
    And User is able to see create platform user button on the Platform Users listing screen
    And User is able to see all the elements on the Platform Users listing screen

  Scenario: User is able to click on the view details button on the Platform Users listing screen
    Given User redirects to the Platform users screen
    And User is able to see view details button on the Platform Users listing screen
    Then User will click view details button on the Platform Users listing screen

  Scenario:User is able to see all the elements in the View details screen on the Platform Users listing screen
    Given User redirects to the Platform users screen
    And User will click view details button on the Platform Users listing screen
    Then User is able to see platform user information on the Platform Users view details listing screen
    And User is able to see Parent org details on the legal users view details screen
    And User is able to see legacy users Parent org details on the legal users view details screen


  Scenario: User is able update parent functionality on Platform User's Details Screen
    Given User redirects to the Platform users screen
    And User will Search for Platform user by Email on the Platform Users listing screen
      | Email |
      |calvinl@traiana.com |
    And User will click view details button on the Platform Users listing screen
    When User Will Click Update Parent Button under Parent org Details Section on Platform User's Details Screen
    And User is able to Search Parent Org-Legal Entity by giving org name on Platform User's Details Screen
      | Org Name |
      |citigroup|
    Then User is able to update parent for Required LEI's by Clicking on Select As Parent button

  Scenario: user is able to add new platform user on Platform User's Details Screen
    Given User redirects to the Platform users screen
    And User will click on create platform user button platform users screen
    When User will Enter User Email ID Create new platform users Screen
#      Creating random mail using random string
      | User email ID |
      | 1ss23@gmail.com|
    And Click on Submit Button Create new platform users Screen
    Then User Will able to see user Details and Legacy details connected Section
    And User will Enter First name, Last name, Contact number and Parent org in the user details Section on Create new platform users Screen
      | First Name | Last Name | Contact Number | Parent Org |
      | Tester     | Test      | 1979867799     |  citigroup |
    And User Will Click on Submit Button and respond the success popup