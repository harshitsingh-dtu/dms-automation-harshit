@document_type=4-way
@orgmanagement
@Regression

Feature: Workflow of Organization Management Validation

  @TC-1353
   Scenario: Verify the search functionality, where search by LEI ID
    Given User navigates to the organisation screen
    Then The search results should appear by typing 2 characters
      |search_orgname|
      |st|
    And The search should not be case sensitive
      |search_orgname|
      |StOrM|
    And The Org name can be alphanumeric
      |search_orgname|
      |1355 STO|

  @TC-1355 @TC-1356
  Scenario: Validation of elements present on the organization screen
    Given User is on the organization Screen
    When User will be able to see predictive search bar and type for searching LEI id's
    |search lei|
    |citigroup|
    And User will be able to see table consisting of columns LEI id, Name of organization, Address and action
    And User will be able to see update button
    Then User will be able to see the pagination

    @TC-1360 @TC-1619
  Scenario: User is able to see all the elements on the Organization Update screen
    Given User will reach the Organization section
    And User is on the update screen
    When User should be able to see all the details of the Organization
    And User should be able to see predictive search bar
    And User should be able to see LEI org type status table
    And User should be able to see cancel button
    And User should be able to see submit button


  @TC-1621  @TC-1623
   Scenario: Verify Filtered Item List for Doc type filter
    Given User will reach the Organization section
    And User is on the update screen
    Then Below the Organisation information section Doc type Filter By default Doc type filter will be set as four way
    When Click on Doc type filter on Organisation update screen
    Then Following doc types should be visible to the user Doc type filter on Organisation update screen
      |doc type|
      |DN      |
      |4 Way|
    And Select data from Doc type filter on Organisation update screen Corresponding result of selecting doc type should be visible on Organisation update screen
      |doc type|
      |DN      |
      |4 Way|



  @TC-1624
  Scenario: Validate case sensitivity for Doc type filter
    Given User will reach the Organization section
    And User is on the update screen
    Then Select data from Doc type filter on Organisation update screen Corresponding result should be visible in the doc type filter
      |doc type|
      |4 way   |
      |4 wAY   |
      |DN|
      |dn|
      |Dn|
      |4 wa|
      |d   |
      |D   |

  @TC-1633 @TC-1632
  Scenario: validate LEI Org type status table data - when doc type 4 way
    Given User will reach the Organization section
    And User is on the update screen
    When User should be able to see all the details of the Organization
    Then for doc type Four Way Org type status column should be contain three further columns Which each will have tabs Online Neutral and Lite

 @TC-1634
  Scenario: validate LEI Org type status table data - when doc type DN
    Given User will reach the Organization section
    And User is on the update screen
    And Set DN doc type in update organization
    When User should be able to see all the details of the Organization
    Then for doc type DN Org type status column should be contain three further columns Which each will have tabs Online Neutral and Lite


  @TC1635
  Scenario: verify bulk update to Online functionality for 4 way doc type and org type PB
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    When  Click on Org type Status for Bulk Update to Online
      |Org type|
      |PB      |
    And Click on Submit button on Organisation Update screen

  @TC1636
  Scenario: verify bulk update to Online functionality for DN doc type and org type EB
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    And Set DN doc type in update organization
    When  Click on Org type Status for Bulk Update to Online
      |Org type|
      |EB      |
    And Click on Submit button on Organisation Update screen
    And Validate successful update message

  @TC1637
  Scenario: verify bulk update to Online functionality for 4 way doc type and org type client
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    And  Click on Org type Status for Bulk Update to Online
      |Org type|
      |Client      |
    Then Click on Submit button on Organisation Update screen
    And Validate successful update message

  @TC1638
  Scenario: verify bulk update to Lite functionality for DN doc type and org type PB
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    And Set DN doc type in update organization
    Then Click on Org type Status for Bulk Update to Lite
      |Org type|
      |PB     |
    And Click on Submit button on Organisation Update screen
    And Validate successful update message

  @TC1631
  Scenario: validate search functionality for diff doc types DN
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    And Set Doc type filter on Organisation update screen
      |doc type|
      |DN   |
    And Search for LEI ID or name that belongs to doc type searched
    And Search for LEI ID or name that does NOT belong to doc type searched
      |random LEI id|
      |dummy data   |

    @TC-1639
    Scenario: verify bulk update to Lite functionality for DN doc type and org type Client
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    And Set DN doc type in update organization
    Then Click on Org type Status for Bulk Update to Lite
      |Org type|
      |Client     |
     And Click on Submit button on Organisation Update screen
      And Validate successful update message

  @TC-1640 @TC-2707
  Scenario: verify bulk update to Lite functionality for 4 way doc type and org type Client
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    Then Click on Org type Status for Bulk Update to Lite
      |Org type|
      |EB     |
    And Verify pop elements
    And Click on Submit button on Organisation Update screen
    And Validate successful update message

  @TC1642
  Scenario: Verify User is able to change org type status to Lite for an indivual LEI for 4 way doc type PB
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    And Set Doc type filter on Organisation update screen
      |doc type|
      |4 Way  |
    When Search for random LEI on organisation update screen
    And Click on Org type status for individual LEI to Lite
      |org type|
      |PB      |
    And Click on Submit button on Organisation Update screen
    And Validate successful update message

  @TC1645
  Scenario: Verify User is able to change org type status to Online for an indivual LEI for 4 way doc type Client
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    And Set Doc type filter on Organisation update screen
      |doc type|
      |4 Way  |
    When Search for random LEI on organisation update screen
    And Click on Org type status for individual LEI to Online
      |org type|
      |Client     |
    And Click on Submit button on Organisation Update screen
    And Validate successful update message

  @TC1647
  Scenario: Verify User is able to change org type status to Online for an indivual LEI for DN doc type PB
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    And Set DN doc type in update organization
    When Search for random LEI on organisation update screen
    And Click on Org type status for individual LEI to Online
      |org type|
      |PB   |
    And Click on Submit button on Organisation Update screen
    And Validate successful update message


  @TC1652
  Scenario: Verify User is able to change org type status to Lite for an indivual LEI for DN doc type Client
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    And Set DN doc type in update organization
    When Search for random LEI on organisation update screen
    And Click on Org type status for individual LEI to Lite
      |org type|
      |Client    |
    And Click on Submit button on Organisation Update screen
    And Validate successful update message


  @TC1653
  Scenario: Verify the side window elements
    Given User will reach the Organization section
    When User will click on random Organisation Update button
    And Set Doc type filter on Organisation update screen
      |doc type|
      |4 Way  |
    When Search for random LEI on organisation update screen
    And Click on LEI name on organisation update screen
    Then Validate side window elements on organisation update screen

