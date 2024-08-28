@document_type=4-way @PulseCheck
@MR @ApprovalMatrix
Feature: Approval matrix data set creation

    Scenario Outline: User an Approval matrix for DMS-958
        Given User is on the create approval matrix screen
        Then user can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
            | organization filter | LEI filter    | org type filter | doc type filter |
            |<organization_filter>|<LEI_filter>   |PB               | 4 Way           |
        And User clicks on Next button
        And User clicks on Cancel button
        Examples:
            | organization_filter | LEI_filter              |
            |ATLANTIC EQUITIES LLP|ATLANTIC EQUITIES LLP    |
            |CITIGROUP INC.       | CITIC Capital China Partners III, L.P. |
