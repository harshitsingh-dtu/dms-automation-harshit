@ApprovalGroupAndApprovalMatrix @ApprovalMatrix
@Regression
Feature: Empty Approval group and approval matrix validations

#Script needs to be fixed shweta - sanity pack
@TC-1339
Scenario: edit approval matrix and add the Approval Group - DN
    Given user is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
        |approval matrix |LEI name  |org type filter|doc type filter|
        |OSTTRA INDIA SERVICES PRIVATE LIMITED           |OSTTRA INDIA SERVICES PRIVATE LIMITED     |PB             |DN             |
    Then user clicks on the update button
    And user reaches on the update screen of the approval matrix
    Then User validates the approval matrix information
        |Organisation name|Doc type|Legal entity name|Org type|
        |OSTTRA INDIA SERVICES PRIVATE LIMITED            |DN      |OSTTRA INDIA SERVICES PRIVATE LIMITED |PB      |
    And User validates the document action dropdown
    And User validates the approval groups dropdown
    Then user will select document action and approval groups
        | Document Action     | approval groups  |
        | Edit Document Terms | Automation_OT_ApprovalGroup_DN_Osttra|
    And user will submit
    And user will click on Submit button of confirmation pop-up
    And user validates the approval matrix screen

# Script Needs to be fixed Shweta - Sanity pack
@TC-1747
Scenario: User can remove approval groups from approval matrix
    Given user is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
        |approval matrix |LEI name  |org type filter|doc type filter|
        |OSTTRA INDIA SERVICES PRIVATE LIMITED           |OSTTRA INDIA SERVICES PRIVATE LIMITED     |PB             |DN             |
    And user clicks on the update button
    Then User will search for the approval group to be removed from approval matrix and remove it
        | Document Action     | approval groups  |
        | Edit Document Terms | Automation_OT_ApprovalGroup_DN_Osttra|
    And user will submit
    And user will click on Submit button of confirmation pop-up
    And user validates the approval matrix screen

@TC-2683
Scenario: DN - Validate that User is not able to add an Approval group with no users in an existing Approval matrix and gets the error message "User not present for Approval group --"
    Given user is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
        |approval matrix |LEI name  |org type filter|doc type filter|
        |OSTTRA INDIA SERVICES PRIVATE LIMITED           |OSTTRA INDIA SERVICES PRIVATE LIMITED     |PB             |DN             |
    Then user clicks on the update button
    And user validates the update approval matrix screen
    Then user will select document action and approval groups
        | Document Action    | approval groups |
        | New Document       | Automation_MR_AG_Empty_|
    And user will submit
    And user will click on Submit button of confirmation pop-up
    And user validates the Approval group warning message

@TC-1799
Scenario: 4way -Approval Group which the user belongs to is added to Approval Matrix
    Given user is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
        |approval matrix |LEI name  |org type filter|doc type filter|
        |OSTTRA INDIA SERVICES PRIVATE LIMITED           |OSTTRA INDIA SERVICES PRIVATE LIMITED |PB             |4 Way          |
    Then user clicks on the update button
    And user validates the update approval matrix screen
    Then user will select document action and approval groups
        | Document Action    | approval groups                 |
        | New Document       | Automation_OT_ApprovalGroup_4way_Osttra|
    And user will submit
    And user will click on Submit button of confirmation pop-up
    And user validates the approval matrix screen

@TC-2355
Scenario: Updating an Approval Matrix for Doc type 4way- Validate the message if group mapping already exists
    Given user is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
        |approval matrix |LEI name  |org type filter|doc type filter|
        |OSTTRA INDIA SERVICES PRIVATE LIMITED |OSTTRA INDIA SERVICES PRIVATE LIMITED |PB             |4 Way          |
    Then user clicks on the update button
    And user validates the update approval matrix screen
    Then user will select document action and approval groups
        | Document Action    | approval groups                 |
        | New Document       | Automation_OT_ApprovalGroup_4way_Osttra|
    And User gets the notification that group mapping already exist

@TC-1800
Scenario: 4way - Approval Group which the user belongs to is removed from Approval Matrix
    Given user is on approval matrix listing screen
    When user searches for a approval matrix and validates the results
        |approval matrix |LEI name  |org type filter|doc type filter|
        |OSTTRA INDIA SERVICES PRIVATE LIMITED |OSTTRA INDIA SERVICES PRIVATE LIMITED |PB             |4 Way          |
    Then user clicks on the update button
    Then User will search for the approval group to be removed from approval matrix and remove it
        | Document Action     | approval groups  |
        | New Document        | Automation_OT_ApprovalGroup_4way_Osttra|
    And user will submit
    And user will click on Submit button of confirmation pop-up
    Then User validates the message
        |Approval matrix updated successfully|
