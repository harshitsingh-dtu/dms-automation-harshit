#@smoke
#@dmsphase2
Feature: DMS-1549 As a user, I should be able to assign a role to any Org user on DocType level
  Background: User will reach Admin User's User management screen
    Given User is on the Dashboard
    When User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User email|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen

  @TC-1887
  Scenario: Validate the Roles item list for Role Mapping dropdown
    Then User will be able to see roles related to DN
    |roles|
  |DN_ORG_VIEWONLY_USER|
  |DN_ORG_USER|
  |DN_DOCUMENT_APPROVER|
  |DN_APPROVAL_MANAGER|
    And User will be able to see roles related to 4 Way
    |roles|
  |4W_ORG_VIEWONLY_USER|
  |4W_ORG_USER|
  |4W_DOCUMENT_APPROVER|
  |4W_APPROVAL_MANAGER|
    And User will be able to see Admin related roles
      |OSTTRA_OPUSER|
      |OSTTRA_PUSER|

@TC-1888
 Scenario: Able to set role "DN_ORG_VIEWONLY_USER"
