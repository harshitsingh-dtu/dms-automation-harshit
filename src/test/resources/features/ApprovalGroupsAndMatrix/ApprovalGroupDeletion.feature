@ApprovalGroupAmendments @Regression @DMGS-7552

Feature: Workflow for Approval Groups and Approval Matrix Amendments

#  @TC=03
#  Scenario: Validate deletion of an approval group if it is linked to an approval matrix
#    Given User is on create new approval group screen
#    And User generates unique the group name,organization name,LEI's,org type
#      | group name                 | organisation name                     | doc type | LEI's                                 | org type |
#      | Approval_Group_Testing_001 | OSTTRA INDIA SERVICES PRIVATE LIMITED | DN       | OSTTRA INDIA SERVICES PRIVATE LIMITED | EB       |
#    Then user will click next button
#    And user is redirected to second screen for new approval screen
#    And User will search for the users to be added and add them
#      | user                       |
#      | sarthak.agrawal@osttra.com |
#    And  User will submit the changes after adding users to the approval group
#    Then
