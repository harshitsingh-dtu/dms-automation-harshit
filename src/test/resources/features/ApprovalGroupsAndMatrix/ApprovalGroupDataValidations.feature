@ApprovalGroupDataValidation @Regression


Feature: Approval group data validations through creation journey

  @TC=1719
  Scenario: Create an Approval group for Doc type 4 Way Validate the displayed data of the LEIs dropdown
    Given User is on create new approval group screen
    And User generates unique the group name,organization name,LEI's,org type
      | group name               | organisation name                     | doc type | LEI's                                 | org type |
      | Approval_Group_Test_0101 | OSTTRA INDIA SERVICES PRIVATE LIMITED | 4 Way    | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB       |
    Then User navigates to the organisation screen
    And User searches for the LEI in the search bar
      | update screen search lei              |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED |
    And user clicks on the update button
    And Set Doc type filter on Organisation update screen
      | doc type |
      | 4 Way    |
    Then User validates that lei is online for org type PB

  @TC=1720
  Scenario: Create an Approval group for Doc type 4 Way Validate the displayed data of the orgType dropdown
    Given User is on create new approval group screen
    And User generates unique the group name,organization name,LEI's,org type
      | group name               | organisation name                     | doc type | LEI's                                 | org type |
      | Approval_Group_Test_0101 | OSTTRA INDIA SERVICES PRIVATE LIMITED | 4 Way    | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB       |
    Then User navigates to the organisation screen
    And User searches for the LEI in the search bar
      | update screen search lei              |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED |
    And user clicks on the update button
    And Set Doc type filter on Organisation update screen
      | doc type |
      | 4 Way    |
    And User validates the Org type is as same as used to create the approval group with the same lei

  @TC=1721
  Scenario: Create new Approval group for 4 Way, which Unable to add user if mapping to LEI Org type does not exist
    Given User is on create new approval group screen
    And User generates unique the group name,organization name,LEI's,org type
      | group name               | organisation name | doc type | LEI's         | org type |
      | Approval_Group_Test_0101 | 3G Fund, L.P.     | 4 Way    | 3G Fund, L.P. | PB       |
    Then user will click next button
    And user is redirected to second screen for new approval screen
    And User will search for the users to be added and validate no record found
      | user                          |
      | hsbc.test1@testsso.osttra.com |
    Then User clicks on Cancel button
    Then User validates for the Approval group name
      | group name               |
      | Approval_Group_Test_0101 |
    Then User will delete the approval group
