@DMS-958 @document_type=4-way @PulseCheck
Feature: Create Approval group and add in the approval matrix

Scenario: User creates an approval group with Users and add it to the approval matrix - This Testcase should run after ApprovalMatrix TC-2
    Given User is on create new approval group screen
    Then User is able to see filters of group name, organisation name, LEI, org type and next button
    And User generates unique the group name,organization name,LEI's,org type
        | group name  | organisation name   |doc type |  LEI's  | org type |
        | Automation  | OSTTRA              | DN   | OSTTRA  | Client       |
    Then clicks on next
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and add them
        |user|
        |surbhi.singh2+auto@osttra.com|
    And  User will submit the changes after adding users to the approval group
    And User validates for the Approval group name
        |group name|
        |Automation|
    Then user is on approval matrix listing screen
    When user searches for a approval matrix
        |approval matrix|
        |OSTTRA INDIA SERVICES PRIVATE LIMITED |
    Then User validates the org type and clicks on Update button
        |org type|
        | Client |
    And user reaches on the update screen of the approval matrix
    Then user will select document action and approval groups
        | Document Action    | approval groups |
        | New Document       | Automation|
    And user will submit
    And user will be able to see create approval matrix button





