@DMS-1 @DMS-12 @DMS-278
Feature: User Management Edit Details Workflow
  @smoke
  Scenario: User will be able to Edit Details of a LEI
    Given User is on the User onboarding screen
    When User will set the organization,status,roles filters
      |organization|status|roles|
      |CITIGROUP INC.|Active|DOCUMENT_APPROVER|
    And User will search for the User
    |User|
    |njdibfm|
    And User will reach on the Edit Details screen
    Then User will perform role mapping,LEI,Org type actions
      |role mapping|LEI|Org type|
      |ORG_USER|CITIGROUP INC.|PB|
    And user will submit the changes

