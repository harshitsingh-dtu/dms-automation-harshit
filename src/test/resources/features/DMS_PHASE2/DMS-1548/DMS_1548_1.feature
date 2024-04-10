@dmsphase2
@document_type=3-way
@smoke
@DMS-1548

Feature: DMS-1548 As a user, I should be able to view new roles as per the document type

  @TC-1819
  Scenario:All roles related to DN doc type should be visible on the screen
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    Then verify roles from Role mapping dropdown
    |roles|
    |DN_ORG_USER|
    |DN_APPROVAL_MANAGER|
    |DN_ORG_VIEWONLY_USER|
    |DN_DOCUMENT_APPROVER|

  @TC-1820
  Scenario:Validate the Role Mapping dropdown data for osttra user
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
#    user should be related to osttra
      |User|
      |maheshshelke@bluepi.in|
    And User will reach on the Edit Details screen
    Then verify roles from Role mapping dropdown
      |roles|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|

  @TC-1821
  Scenario:Validate the Role Mapping dropdown data for Non- osttra user
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
#    user shouldn't be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    Then verify roles from Role mapping dropdown
      |roles|
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_ORG_VIEWONLY_USER|
      |DN_DOCUMENT_APPROVER|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_DOCUMENT_APPROVER|
      |4W_ORG_USER|