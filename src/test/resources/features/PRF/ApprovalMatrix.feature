@MR @PRF
Feature: Approval matrix data set creation - MR

Scenario: User an Approval matrix for DMS-958(TC-1)
    Given User is on the create approval matrix screen
    Then user can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
        | organization filter | LEI filter              | org type filter | doc type filter |
        |ATLANTIC EQUITIES LLP|ATLANTIC EQUITIES LLP    |PB               | 4 Way           |
    And User clicks on Next button
    And User clicks on Cancel button


Scenario: User an Approval matrix for DMS-958(TC-2)
    Given User is on the create approval matrix screen
    Then user can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
        | organization filter | LEI filter                                | org type filter | doc type filter |
        |CITIGROUP INC.       | CITIC Capital China Partners III, L.P.    |PB               | 4 Way           |
    And User clicks on Next button
    And User clicks on Cancel button



