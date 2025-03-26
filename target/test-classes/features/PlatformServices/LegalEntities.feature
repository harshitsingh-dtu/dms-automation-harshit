@smoke @document_type=4-way

Feature: Validation of Legal Entities functionality for platform services
  Background: redirecting to legal entities screen
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Legal Entities

  Scenario: User is able to see all the elements on the legal entity listing screen
    Given User redirects to the Legal Entity screen
    Then User is able to see search functionality by LEI ID or Legal Entity name
    And User is able to see Legal enity type filter on the legal entity listing screen
    And User is able to see parent org filter on the legal entity listing screen
#    And User is able to see the download button on the legal entity listing screen
    And User is able to see the columns on the legal entity listing screen
    And User is able to see view details button on the legal entity listing screen


  Scenario: User is able to use search functionality
    Given User redirects to the Legal Entity screen
    When user types into the search functionality by LEI ID or Legal Entity name
      |LEI ID|
      |894500WX4LSGL0DYSX78|


  Scenario: User is able to use the Legal enity type filter
    Given User redirects to the Legal Entity screen
    When User types into legal entity filter
      |filter|
      |child|
    Then User will get corresponding result to legal entity filter
      |filter|
      |Child|

  Scenario: User is able to use the Parent org filter
    Given User redirects to the Legal Entity screen
    When User types into Parent org filter
      |filter|
      |SSR MINING INC.|
    Then User will get corresponding result to parent org filter
      |filter|
      |SSR MINING INC.|

  Scenario: User is able to click on the view details button on the legal entity listing screen
    Given User redirects to the Legal Entity screen
    And User is able to see view details button on the legal entity listing screen
    Then User will click view details button on the legal entity listing screen

  Scenario: User is able to see all the elements in the View details screen
    Given User redirects to the Legal Entity screen
    When User will click view details button on the legal entity listing screen
    Then User is able to see legal entity information
    And User is able to see Parent org details on the view details screen for legal entities
    And User is able to see back button on the view details screen for legal entities