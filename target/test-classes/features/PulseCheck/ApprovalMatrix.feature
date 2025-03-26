@document_type=4-way @PulseCheck
@MR @ApprovalMatrix
Feature: Approval matrix data set creation

    Scenario Outline: User an Approval matrix for DMS-958
        Given User is on the create approval matrix screen
        Then user validates and fills the organization filter,LEI filter,org type filter,doc type filter on create approval matrix screen
            | organisation name | LEI filter    | org type filter | doc type filter |
            |<organisation_filter>|<LEI_filter>   |PB               | 4 Way           |
        And User clicks on Next button
        And User clicks on Cancel button
        Examples:
            | organisation_filter | LEI_filter              |
            |ATLANTIC EQUITIES LLP|ATLANTIC EQUITIES LLP    |
            |CITIGROUP INC.       | CITIC Capital China Partners III, L.P. |
