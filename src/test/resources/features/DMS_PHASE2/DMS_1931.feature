@smoke
@document_type=3-way
Feature: DMS 1549 As a user I should be able to assign a role to any Org user on DocType level

  Background: Admin User will reach User management screen
    Given User is on the Dashboard
    When User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User email|
      |sanjeetmishra@bluepi.in|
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
  Scenario:Able to set role DN_ORG_VIEWONLY_USER
    When Assign below roles to the user
      |roles|
      |DN_ORG_VIEWONLY_USER|
    And User will Submit the update user service
    When User will search for the User
      |User email|
      |sanjeetmishra@bluepi.in|
    And User will reach on the Edit Details screen
    Then User should be able to see the updated role
      |roles|
      |DN_ORG_VIEWONLY_USER|

  @TC-1889
  Scenario: Able to set role DN_ORG_USER
    When Assign below roles to the user
      |roles|
      |DN_ORG_USER|
    And User will Submit the update user service
    When User will search for the User
      |User email|
      |sanjeetmishra@bluepi.in|
    And User will reach on the Edit Details screen
    Then User should be able to see the updated role
      |roles|
      |DN_ORG_USER|

  @TC-1890
  Scenario: Able to set role "DN_APPROVAL_MANAGER"
    When Assign below roles to the user
      |roles|
      |DN_APPROVAL_MANAGER|
    And User will Submit the update user service
    When User will search for the User
      |User email|
      |sanjeetmishra@bluepi.in|
    And User will reach on the Edit Details screen
    Then User should be able to see the updated role
      |roles|
      |DN_APPROVAL_MANAGER|

  @TC-1891
  Scenario: Able to set role "DN_DOCUMENT_APPROVER"
    When Assign below roles to the user
      |roles|
      |DN_DOCUMENT_APPROVER|
    And User will Submit the update user service
    When User will search for the User
      |User email|
      |sanjeetmishra@bluepi.in|
    And User will reach on the Edit Details screen
    Then User should be able to see the updated role
      |roles|
      |DN_DOCUMENT_APPROVER|
  Feature: As a user, I should be able to add general terms based on selected participants
    Background: User is on All Document listing screen
      Given User is on the Dashboard

    @TC-2109
    Scenario: Validate General Tab is visible to the User, While Creating Documents
      When User clicks on Create New Document
      When User will fill in all the fields
        | Prime Broker |
        |osttra|
#      And User clicks on Next button
#      Then Document Create Successfully message should be visible to the User and would be redirected to next screen
#      And General Tab should be visible to the User, along with the other tabs
