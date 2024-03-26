@smoke @document
@dmsphase1
@document_type=4-way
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
      |filter |
      |FX     |

  Scenario: User is able to set Document type filter on the document screen
    Given User is on the all document screen
    Then User can see Document type filter
    And User is able to type into Document type filter
      |filter |
      |4 Way |

  Scenario: User is able to set Document initiator filter on the document screen
    Given User is on the all document screen
    Then User can see Document initiator filter
    And User is able to type into Document initiator filter
      |filter |
      |OSTTRA|

  Scenario: User is able to set status filter on the document screen
    Given User is on the all document screen
    And User can see the status filter
    Then User is able to type into status filter
      |filter |
      |Terminated|

  Scenario: User is able to set Document actions on the document screen
    Given User is on the all document screen
    Then User can see Document actions filter
    And User is able to type into Document actions filter
      |filter |
      |EDIT APPROVAL WORKFLOW|