@smoke
@document_type=3-way
  @DMS_1468
Feature: DMS-1468 Organisation DocType UI Change

  Background: User reaches Organisation listing screen
    Given User navigates to the organisation screen
@TC1619 @TC1620 @TC1621
Scenario: Verify Organisation Edit screen
  When User will click on the Update button
  Then Below the Organisation information section, Doc type Filter. By default Doc type filter will be set as four way
  And In the LEI Org type status table, Doc type column should be visible
 And In the LEI Org type status table, for the LEI Org type status mapping as Online or Lite There will be three states Lite Neutral and Online
  |status|
  |Lite  |
  |Online|
  |Neutral|

  @TC1622
  Scenario: Verify Filtered Item List for Doc type filter
    When User will click on the Update button
    Then Below the Organisation information section, Doc type Filter. By default Doc type filter will be set as four way
    When Click on Doc type filter on Organisation update screen
    Then Following doc types should be visible to the user Doc type filter on Organisation update screen
    |doc type|
    |DN      |
    |4 Way|
@TC1623 @TC1626 @TC1627
  Scenario: Validate Displayed Data for Doc type filter
  When User will click on the Update button
  Then Below the Organisation information section, Doc type Filter. By default Doc type filter will be set as four way
  When Click on Doc type filter on Organisation update screen
  And Select data from Doc type filter on Organisation update screen Corresponding result of selecting doc type should be visible on Organisation update screen
    |doc type|
    |DN      |
    |4 Way|

  @TC1624
  Scenario: Validate case sensitivity for Doc type filter
    When User will click on the Update button
    Then Below the Organisation information section, Doc type Filter. By default Doc type filter will be set as four way
    When Click on Doc type filter on Organisation update screen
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

  @TC1625
  Scenario: verify the static information- organisation information
    When User will click on the Update button
    Then Verify the static information on Organisation update screen by changing the filter
@TC1630
Scenario: validate search functionality for diff doc types 4 way
  When User will click on random Organisation Update button
  And Set Doc type filter on Organisation update screen
  |doc type|
  |4 Way   |
  And Search for LEI ID or name that belongs to doc type searched
  And Search for LEI ID or name that does NOT belong to doc type searched
  |random LEI id|
  |dummy data       |
  @TC1631
  Scenario: validate search functionality for diff doc types DN
    When User will click on random Organisation Update button
    And Set Doc type filter on Organisation update screen
      |doc type|
      |DN   |
    And Search for LEI ID or name that belongs to doc type searched
    And Search for LEI ID or name that does NOT belong to doc type searched
      |random LEI id|
      |dummy data       |
  @TC1632 @TC1634
  Scenario: validate the org type status column for DN doc type
    When User will click on random Organisation Update button
    And Set Doc type filter on Organisation update screen
      |doc type|
      |DN   |
    Then for doc type DN, Org type status column should be contain three further columns Which each will have tabs Online Neutral and Lite
    |org type|
    |PB|
    |EB|
    |Client|

    @TC1633
    Scenario: validate the org type status column for 4 Way doc type
      When User will click on random Organisation Update button
      And Set Doc type filter on Organisation update screen
        |doc type|
        |4 Way   |
      Then for doc type Four Way, Org type status column should be contain three further columns Which each will have tabs Online Neutral and Lite
        |org type|
        |PB|
        |Client|
  @TC1635
  Scenario: verify bulk update to Online functionality for 4 way doc type and org type PB
    When User will click on random Organisation Update button
    And Set Doc type filter on Organisation update screen
      |doc type|
      |4 Way   |
    When  Click on Org type Status for Bulk Update to Online
    |Org type|
    |PB      |
    And Click on Submit button on Organisation Update screen

    @TC1636
  Scenario: verify bulk update to Online functionality for DN doc type and org type EB
      When User will click on random Organisation Update button
      And Set Doc type filter on Organisation update screen
        |doc type|
        |DN  |
      When  Click on Org type Status for Bulk Update to Online
        |Org type|
        |EB      |
      And Click on Submit button on Organisation Update screen
@TC1637
  Scenario: verify bulk update to Online functionality for 4 way doc type and org type client
  When User will click on random Organisation Update button
  And Set Doc type filter on Organisation update screen
    |doc type|
    |4 Way  |
  When  Click on Org type Status for Bulk Update to Online
    |Org type|
    |Client      |
  And Click on Submit button on Organisation Update screen

  @TC1638
  Scenario: verify bulk update to Lite functionality for DN doc type and org type PB
    When User will click on random Organisation Update button
    And Set Doc type filter on Organisation update screen
      |doc type|
      |Dn  |
    When  Click on Org type Status for Bulk Update to Lite
      |Org type|
      |PB     |
    And Click on Submit button on Organisation Update screen
  @TC1639
  Scenario: verify bulk update to Lite functionality for DN doc type and org type Client
      When User will click on random Organisation Update button
      And Set Doc type filter on Organisation update screen
        |doc type|
        |Dn  |
      When  Click on Org type Status for Bulk Update to Lite
        |Org type|
        |Client    |
      And Click on Submit button on Organisation Update screen

 