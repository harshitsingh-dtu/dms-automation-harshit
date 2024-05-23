@dmsphase2
@document_type=3-way
@smoke
@DMS-1548

Feature: DMS-1548 As a user, I should be able to view new roles as per the document type
#=======================================Org Management==============================================

  @TC-1824
  Scenario:Validate the role 'EDIT_LEI_ORG_TYPE_ALL' for Org Management
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
      |User|
      |maheshshelke@bluepi.in|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
    And Remove roles
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |4W_ORG_USER|
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |maheshshelke@bluepi.in|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on organisation
    And select max Records per page
    And Verify update button is visible for all LEI org types

  @TC-1822
  Scenario:Validate the role 'VIEW_ALL' for Org Management
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
      |User|
      |maheshshelke@bluepi.in|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
    And Remove roles
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |4W_ORG_USER|
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |maheshshelke@bluepi.in|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on organisation
    And select max Records per page
    And Verify user can see other orgs on Organisations Management listing screen
