@smoke @document
@dmsphase1
Feature: Workflow for Basic filtering of Document page
  Scenario:User is able to see all the filters on the document page
    Given User is on the all document screen
    Then User can see Allowed currency filter
    And User can see Document type filter
    And User can see Document initiator filter
    And User can see the status filter
    And User can see Document actions filter

  Scenario: User is able to set Allowed currency filter on the document screen
    Given User is on the all document screen
    Then User can see Allowed currency filter
    And User is able to type into Allowed currency filter
  Scenario: User is able to set Document type filter on the document screen
    Given User is on the all document screen
    Then User can see Document type filter
    And User is able to type into Document type filter

  Scenario: User is able to set Document initiator filter on the document screen
    Given User is on the all document screen
    Then User can see Document initiator filter
    And User is able to type into Document initiator filter

  Scenario: User is able to set status filter on the document screen
    Given User is on the all document screen
    Then User can see status filter
    And User is able to type into status filter

  Scenario: User is able to set Document actions on the document screen
    Given User is on the all document screen
    Then User can see Document actions filter
    And User is able to type into Document actions filter