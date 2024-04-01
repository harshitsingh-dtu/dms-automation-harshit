@smoke
@dmsphase1
@notifications
Feature: Workflow for Notification Validations


  Scenario: User is able to check for notifications
    Given User will go to landing screen
    Then User will click on notifications icon
    Then User will be click on selected or view all notifications
    And User is able to verify the notification status

  Scenario: User is able to verify notification for create currency group
    Given User is on the Currency screen
    And User go to create new group screen
    When User types the group name
      |group name|
      |test_1999_qa|
    And User types the organization name
      |organisation name|
      |citigroup|
    And User will search for the currency and select them
      |currency list|
      |AED|
      |BHD|
      |BIF|
    And User will submit the changes
    Then User will check the notification for create currency group

  Scenario: User is able to verify notification for update currency group
    Given User is on the Currency screen
    And User will search for the new created currency group
      |group name|
      |test_1999_qa|
    Then User reaches the update screen
    And User will search for the currency and select them for the updated screen
      |updated currency list|
      |cmp|
      |LVL |
      |crc|
    And User will remove the currency after searching them
      |remove currency list|
      |BHD|
      |BIF|
    And User will submit the changes
    Then User will check the notification for update currency group

  Scenario: User is able to verify notification for create product group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And Enters the new Product group name
      | Product Group Name   |
      | automation_test6|
    And Select the Organisation Name
      | Organisation Name |
      | All               |
    Then Select asset class in Auth Products
      | Asset Class |
      | FX          |
    Then Select product family in Auth Products
      | Product Family |
      | Cash           |
    And Select product in Auth Product
      | Product |
      | Spot    |
    Then Click on Add Product Line
    And Click on Submit
    Then User will check the notification for create product group

  Scenario: User is able to verify notification for update product group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on search for the product group to update
      | Product group |
      | automation_test6|
    And Clicks on update button
    Then User update the asset class, product family, product to update the group
      | Asset Class | Product Family  | Product |
      | FX          | Vanilla Options | Vanilla Option |
    And Clicks on Submit Button
    Then User will check the notification for update product group

  Scenario:User is able verify notification for document template
    Given User will go to Document template screen
    Then User will be redirected to create screen after clicking create New template button
    And User input details to create a new Document Template
      | Template Name    | Organisation | Doc Type |
      | automation_test6 | OSTTRA   | 4 way    |
    And User will click next and gets redirected to other create screen
    When User will click on the Approval Workflow tab
    Then User will use drag and drop option required for approval sequence and click next
    Then User will check the notification for update document template

  Scenario: Verify role mapping notification to assign a role to user
    Given User is on the User onboarding screen
    When User will set the organization,status,roles filters
      |organisation|status|roles|
      |JPMORGAN CHASE & CO|Active|4W_DOCUMENT_APPROVER|
    And User will search for the User
      |User|
      |test user2|
    And User will reach on the Edit Details screen
    Then User is able to see role mapping dropdown
    And User is able to assign a role
      |role mapping|
      |4W_ORG_USER|
    Then User checks the notification for assigning a role to user

  Scenario: Verify role mapping notification to remove a role from user
    Given User is on the User onboarding screen
    When User will set the organization,status,roles filters
      |organisation|status|roles|
      |JPMORGAN CHASE & CO|Active|4W_ORG_USER|
    And User will search for the User
      |User|
      |test user3|
    And User will reach on the Edit Details screen
    Then User is able to see role mapping dropdown
    And User is able to remove a role
      |role mapping|
      |4W_ORG_USER|
    Then User checks the notification for removing a role from user

  Scenario: Verify add LEI/Org type mapping notification for user
    Given User is on the User onboarding screen
    When User will set the organization,status,roles filters
      |organisation|status|roles|
      |CITIGROUP INC.|Active|4W_DOCUMENT_APPROVER|
    And User will search for the User
      |User|
      |test user7|
    And User will reach on the Edit Details screen
    Then User checks LEIs,Doc Type and Orgtype dropdowns
    And User is able to select Doc type from Doc type dropdown
      |Doc Type|
      |4 Way|
    And User is able to select LEI from LEIs dropdown
      |LEI|
      |CITIGROUP INC.|
    And User is able to select Org type from Org type dropdown
      |Org type|
      |PB|
    And User is able to add the LEI Org type combination
    And Submit the update user service
    Then User will check the notification for adding LEI/Org to user

  Scenario: Verify remove LEI/Org type mapping notification for user
    Given User is on User Management Edit Details screen
      |users|
      |test user7|
    Then User will search for LEI org type and remove it on the user management service edit screen
      |Org LEI|Org type|
      |CITIGROUP INC.|PB|
    And Submit the update user service
    Then User will check the notification for removing LEI/Org from user

  Scenario: Verify the toggle button notification on the User management screen
    Given User is on the User onboarding screen
    When User will search for the User
      |User|
      |harsh kaushik|
    Then User should be able to able the status of toggle button
    Then User will see the notification to change the status of toggle button

  Scenario: User is able to check notification for new document draft
    Given User is on Document Page
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    When User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2
      | Prime Broker 1 | Clients 1 | Prime Broker 2 | Clients 2 |
      |ANAND BHAWAN|3243575 CANADA INC.|JPMorgan Evergreen Fund|1355 STORM PARKWAY LLC|
    Then User clicks on Next button
    Then User is able to check the notification for new document draft

  @bulkedit
  Scenario: Verify notification for approving the document
    Given User is on the all document screen
    When User set the filter expect in approval
      |filter|
      |In-approval|
    And Search for document version
      |document version ID|
      |4W-974130-A-001|
    Then User will click on approval button
    And User will select the approval group and click approve
      |Approval group|
      |test__approval@group|
    Then User will check the notification for document approval

  @bulkedit
  Scenario: Verify notification for rejecting the document
    Given User is on the all document screen
    When User set the filter expect in approval
      |filter|
      |In-approval|
    And Search for document version
      |document version ID|
      |4W-593472-A-001|
    Then User will click on reject icon
    And User will select the approval group and click reject
      |Approval group|
      |test__approval@group|
    Then User will check the notification for document rejected

  @bulkedit
  Scenario: Verify notification for cancelling the document
    Given User is on the all document screen
    When User set the filter expect in approval
      |filter|
      |In-approval|
    And Search for document version
      |document version ID|
      |4W-271716-A-001|
    Then User will click on cancel icon and select yes
    Then User will check the notification for document cancelled


  Scenario: Verify notification for terminating the document
    Given User is on the all document screen
    When User set the filter expect in approval
      |filter|
      |Enforced|
    And Search for document version
      |document version ID|
      |4W-449533-A-001|
    Then User will click on terminate icon
    And User will select acting as and click submit
      |acting as|
      |ANAND BHAWAN|
    Then User will check the notification for document terminated