 @DMS-112
@approvalgroup
 @smoke
Feature: Workflow for Approval Groups Validation

  @TC-1331 @TC-1384
  Scenario: verify that approval group listing screen is visible
    Given User is on Approval group screen
    Then List of Approval group should be visbile to the user


    @TC-1393
  Scenario: verify that Create approval group button is visible on this page
    Given User is on Approval group screen
    Then Create Approval button is visible to the user

    @TC-1387
  Scenario: Verify that search bar functionality
    Given User is on Approval group screen
    When User searches for group name in the search bar
      |group name|
      |test_auto_1234|
    Then Corresponding group name in the list will be shown

  @TC-1385
  Scenario:verify that all the information in approval group table is correct
    Given User is on Approval group screen
    Then User should be able to see  Group name Organisation Name, Legal Enity Name, Org Type, Number of Users, Created on and Action columns in the table

    @TC-1386
      Scenario: Verify details of listed user
      Given User is on Approval group screen
      When User searches for group name in the search bar
        |group name|
        |test_auto_1234|
      Then Corresponding group name in the list will be shown
      And All the details corresponding to the approval group should be visible


  @TC-1388
  Scenario: Verify pagination
    Given User is on Approval group screen
    Then User can see showing page
    And User can see Records per page
    And User can see Current read count
    And when the user is on the first page then prev button should be disabled
    And when the user is on the last page then next button should be disabled
