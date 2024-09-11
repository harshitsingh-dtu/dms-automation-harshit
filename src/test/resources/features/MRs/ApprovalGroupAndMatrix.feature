@Global_MRs @document_type=4-way
Feature: Validate one time data exists or not

Scenario: User creates an Empty Approval Group - Dataset for TC-2683
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User generates unique the group name,organization name,LEI's,org type
      | group name              | organisation name |doc type  | LEI's          | org type |
      | Automation_MR_AG_Empty_ | CITIGROUP INC.    | DN    |CITIGROUP INC. | PB       |
    And User clicks on Next button
    And user is redirected to second screen for new approval screen
    And User clicks on Cancel button
    And User validates for the Approval group name
      |group name             |
      |Automation_MR_AG_Empty_|

#Scenario Outline: User an Approval matrix for DMS-958
#  Given User is on the create approval matrix screen
#  Then user validates and fills the organization filter,LEI filter,org type filter,doc type filter on create approval matrix screen
#    | organisation filter | LEI filter    | org type filter | doc type filter |
#    |<organisation_filter>|<LEI_filter>   |PB               | 4 Way           |
#  And User clicks on Next button
#  And User clicks on Cancel button
#  Examples:
#    | organisation_filter | LEI_filter              |
#    |ATLANTIC EQUITIES LLP|ATLANTIC EQUITIES LLP    |
#    |CITIGROUP INC.       | CITIC Capital China Partners III, L.P. |