@PRF @DMS-958 @document_type=4-way
Feature: Empty Approval group and approval matrix validations

Scenario: User creates an empty approval group and add it to the approval matrix - This Testcase should run after ApprovalMatrix TC-1
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User generates unique the group name,organization name,LEI's,org type
        | group name  | organization name     | LEI's                 | org type |
        | Empty       | ATLANTIC EQUITIES LLP | ATLANTIC EQUITIES LLP | PB       |
    And User clicks on Next button
    And User clicks on Cancel button
    And User validates for the Approval group name
        |group name|
        |Empty|
    Then user opens approval matrix screen
    When user searches for a approval matrix
        |approval matrix|
        | ATLANTIC EQUITIES LLP  |
    Then User validates the org type and clicks on Update button
        |org type|
        | PB |
    And user validates the update approval matrix screen
    Then user will select document action and approval groups
        | Document Action    | approval groups |
        | New Document       | Empty|
    And user validates the Approval group warning message

Scenario: User creates an approval group with Users and add it to the approval matrix - This Testcase should run after ApprovalMatrix TC-2
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User generates unique the group name,organization name,LEI's,org type
        | group name  | organization name   | LEI's                             | org type |
        | Automation  | CITIGROUP INC. | CITIC Capital China Partners III, L.P. | client       |
    Then clicks on next
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
        |users|
        |surbhi.singh2@osttra.com|
    And  User will submit the changes after adding users to the approval group
    And User validates for the Approval group name
        |group name|
        |Automation|
    Then user opens approval matrix screen
    When user searches for a approval matrix
        |approval matrix|
        |CITIC Capital China Partners III, L.P.  |
    Then User validates the org type and clicks on Update button
        |org type|
        | client |
    And user validates the update approval matrix screen
    Then user will select document action and approval groups
        | Document Action    | approval groups |
        | New Document       | Automation|
    And user validates the approval matrix screen

Scenario: User is  able to approve the Document when the User is in Approval group and added in Approval matrix for Document approval
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
        | Document Type | Acting As |
        | 4 Way         | Client        |
    When User select unique parties as Client1,PrimeBroker2
        | Clients 1    | Prime Broker 2 |
        |CITIC Capital China Partners III, L.P.  |C R E Brooke Will Trust  |
    Then User clicks on Next button
    Then User adds the approval workflow
        | Participants | DocumentAction |
        | Client1         | New Document    |
    Then User select rules in Enforcement rule
    Then User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    Then User validates the document status
        | Document status |
        | In_approval     |
    Then User approves the document
    Then User select the approval group
    Then User waits for some time, refreshes the page and validates the status




