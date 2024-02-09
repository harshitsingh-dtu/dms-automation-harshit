@DMS-1 @DMS-12 @DMS-278
@smoke
@usermanagement
@dmsphase1
Feature: Validation of User Management Edit Details Screen Elements

  @TC-1371
  Scenario: User Information should be visible on the Edit screen
    Given User is on User Management Edit Details screen
      |users|
      |test user10|
    Then User will see all the information


  @TC-1372 @TC-1376 @TC-1380
  Scenario: Verify Edit button of User management service
    Given User is on the User onboarding screen
    When User will search for the User
      |User|
      |test user10|
    And User will reach on the Edit Details screen
    Then User can see role mapping,LEI,Org type actions

  @TC-1378
  Scenario: verify active button on user service Edit screen
    Given User is on User Management Edit Details screen
      |users|
      |test user10|
    Then User can see Active in Active toggle button


  @TC-1377
  Scenario: User should be able to see all the LEI's
    Given User is on User Management Edit Details screen
      |users|
      |test user7|
    When User will search lei on the screen Org LEI
      |Org LEI|
      |CITIGROUP INC.|
    And User will search org type on the screen Org type
      |Org type|
      |Client|
    Then User should get a list of LEI's


  Scenario: User will be able to Edit Details of a LEI
    Given User is on the User onboarding screen
    When User will set the organization,status,roles filters
      |organization|status|roles|
      |CITIGROUP INC.|Active|4W_ORG_VIEWONLY_USER|
    And User will search for the User
      | User        |
      | test user10 |
    And User will reach on the Edit Details screen
    Then User will perform role mapping,Doc type,LEI,Org type actions
      |role mapping|Doc Type|LEI|Org type|
      |4W_ORG_USER|4 Way|CITIGROUP INC.|PB|
    And user will submit the changes


  @TC-1373 @TC-1374 @TC-1381
  Scenario: Verify role mapping dropdown on user management service edit screen
    Given User is on the User onboarding screen
    When User will set the organization,status,roles filters
      | organisation        | status | roles                |
      | JPMORGAN CHASE & CO | Active | 4W_DOCUMENT_APPROVER |
    And User will search for the User
      |User|
      |test user1|
    And User will reach on the Edit Details screen
    Then User is able to see role mapping dropdown
    And User is able to assign a role
      |role mapping|
      |4W_ORG_USER|
    And User is able to remove a role
      |role mapping|
      |4W_ORG_USER|



  @TC-1373 @TC-1374 @TC-1381
  Scenario: Verify remove role mapping dropdown on user management service edit screen
    Given User is on the User onboarding screen
    When User will set the organization,status,roles filters
      | organisation        | status | roles       |
      | JPMORGAN CHASE & CO | Active | 4W_ORG_USER |
    And User will search for the User
      | User       |
      | test user1 |
    And User will reach on the Edit Details screen
    Then User is able to see role mapping dropdown
    And User is able to remove a role
      |role mapping|
      |4W_ORG_USER|

  @TC-1377
  Scenario: verify LEI/Org type mapping on user management service Edit screen
    Given User is on the User onboarding screen
    When User will set the organization,status,roles filters
      | organisation   | status | roles                |
      | CITIGROUP INC. | Active | 4W_DOCUMENT_APPROVER |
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


  @TC-1382
  Scenario: verify edit/remove for LEI/Org Type on user management service Edit screen
    Given User is on User Management Edit Details screen
      |users|
      |test user7|
    Then User will search for LEI org type and remove it on the user management service edit screen
      | Org LEI        | Org type |
      | CITIGROUP INC. | PB        |
    And Submit the update user service