@ApprovalGroupAndApprovalMatrix @Regression
@ApprovalMatrix @DMGS-7551 @DMGS-7542

Feature: Approval Group name amendment

@TC-01
Scenario: Verify use of 'Update' action for renaming
    Given User is on Approval group screen
    When User validates the search field
    When User searches for Approval group name in the search bar and validates
        |group name|
        |Automation_OT_ApprovalGroup_4way_Osttra|
    And user will be able to see update button
    Then User clicks on update button
    And user is redirected to second screen for new approval screen
    Then User updates the group name
        |Approval Group Name                           |
        |Automation_OT_ApprovalGroup_4way_Osttra_test  |
    Then User will click on Submit Button
    Then User validates the message
        |Group name updated successfully.|

#    Failing due to bug
#@TC-02
#Scenario: Verify An 'Ok' advisory message appears: "All existing Approval Matrices that use this Approval Group will have their name updated automatically."
#    Given User is on Approval group screen
#    When User validates the search field
#    When User searches for Approval group name in the search bar and validates
#        |group name|
#        |Automation_AG_empty_test_|

@TC-03 @TC-12
Scenario: Verify use of 'Update' action for renaming
    Given user is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
        |approval matrix                        |LEI name                              |org type filter|doc type filter|
        |OSTTRA INDIA SERVICES PRIVATE LIMITED  |OSTTRA INDIA SERVICES PRIVATE LIMITED |PB             |4 Way          |
    Then user clicks on the update button
    And user validates the update approval matrix screen
    Then User validates for the updated Approval group name in Approval matrix
        |Automation_OT_ApprovalGroup_4way_Osttra_test |

@TC-04
Scenario: Validate the duplicate validation on Amend
    Given User is on Approval group screen
    When User generates unique the group name,organization name,LEI's,org type
        | group name                                 | organisation name                        | doc type | LEI's          | org type |
        |Automation_OT_ApprovalGroup_4way_Osttra_test| OSTTRA INDIA SERVICES PRIVATE LIMITED    | 4 Way    | OSTTRA         | PB       |
    Then clicks on next
    Then User validates the message
        |Group name already exists. |

@TC-05 @TC-06 @TC-07 @TC-08 @TC_18
Scenario: Validate the validations & multiple updates
    Given User is on Approval group screen
    When User validates the search field
    When User searches for Approval group name in the search bar and validates
        |group name|
        |Automation_OT_ApprovalGroup_4way_Osttra_test|
    And user will be able to see update button
    Then User clicks on update button
    And user is redirected to second screen for new approval screen
    Then User updates the group name
        |Approval Group Name |
        | |
    Then User will click on Submit Button
    Then User validates the message
        |Input Fields Validation Failed. Approval Group name cannot be empty.|
    Then User updates the group name
        |Approval Group Name                        |
        | Automation_OT_ApprovalGroup_4way_Osttra   |
    Then User will click on Submit Button
    Then User validates the message
        |Group name updated successfully.|

#TC_09 TC_10 TC_11 TC_13 TC_14 TC_15 TC_16 TC_17
#    TC_20 & TC_21 - To be done by Akshita

@DMGS=7542 @TC-01 @TC-02 @TC-03 @TC-06 @TC-08
Scenario: Validate the Audit Trail for Approval Group Update
    Given User is on Approval group screen
    When User searches for Approval group name in the search bar and validates
        |group name|
        |Automation_OT_ApprovalGroup_4way_Osttra_test|
    Then User clicks on Audit button for Approval Group
    And User Validates the Approval Group Audit history Screen
    And User Validates the data on Approval Group Audit history Screen
        | Group Name                              | Audit Event  | Date     | Updated By                    | Event Changes |
        | Automation_OT_ApprovalGroup_4way_Osttra | Update Group | Current  |hsbc.test1@testsso.osttra.com  | Approval group name updated: From "Automation_OT_ApprovalGroup_4way_Osttra_test" to " Automation_OT_ApprovalGroup_4way_Osttra" |

#    TC_09 / TC_10 / TC_11 / - Sarthak
#    TC_12 - Invalid TC
#    TC_13 - Multi User


