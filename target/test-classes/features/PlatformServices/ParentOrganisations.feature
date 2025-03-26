@smoke
@OCO-2069
@TC-1577
@document_type=4-way

Feature: Validation of Platform organisations functionality for platform services

  Background: User reaches the platform organisation screen
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Parent Organisations
    And Verifies the Parent Organisations Page

  Scenario: User is able to see all the elements on the legal entity listing screen
    Given Verifies the Parent Organisations Page
    Then User is able to see search by organisation name or parent LEI ID on parent organisation screen
    And User is able to see last updated filter on parent organisation screen
    And User is able to see date and time filter on parent organisation screen
    And User is able to see status filter on parent organisation screen
    And User is able to see following columns on parent organisation screen
    And User is able to see view details button on parent organisation screen

  Scenario: User is able to use search functionality on parent organisation screen
    Given Verifies the Parent Organisations Page
    When user types into the search functionality by organisation name or parent LEI ID
      |search|
      |254900XLQQY5D6Y7PT64|

  Scenario: User is able to use the Last Updated by filter
    Given Verifies the Parent Organisations Page
    When User types into Last Updated filter
      |filter|
      |app_svc_user@osttra.com|

  Scenario: User is able to use the status filter
    Given Verifies the Parent Organisations Page
    When User types into status filter
      |filter|
      |enabled|

  Scenario: User is able to click on the view details button on parent organisation screen
    Given Verifies the Parent Organisations Page
    And User is able to see view details button on parent organisation screen
    Then User will click view details button on parent organisation screen

  Scenario: User is able to see all the elements in the View details screen on parent organisation screen
    Given Verifies the Parent Organisations Page
    And User will click view details button on parent organisation screen
    Then User is able to see Parent organisation details
    Then User is able to see legacy org details
    Then User is able to see child LEIs details
    Then User is able to see platform user details


  Scenario: User is able to Verify Org create functionality for Parent Organisations
    Given Verifies the Parent Organisations Page
    And User will click on the +Create new Org button on parent organisation screen
    When User search for organisation on Create new organisation screen
      | organisation Name / LEI's Name |
      | 0031 Holding B.V. |
    Then user will click on the Create new Button on Create new organisation screen
    And User fill required fileds organisation name, Addressline, Country, City and Postcode on  Create new organisation screen
      | organisation name | Addressline | Country | City | Postalcode |
      | Osttra  | 46 S 17thhhhhh St Newark New Mexico | United States | Newyork | 07106 |
    And User will click on submit button and validate Success popup on Create new organisation screen