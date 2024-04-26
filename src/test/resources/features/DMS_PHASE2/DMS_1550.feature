@dmsphase2
@document_type=3-way
@smoke
@DMS-1550
Feature: DMS-1550 As a user, I should be able to edit or view  documents according to assigned roles and document types
  Background:
    Given User is on document listing screen

      @TC-2000
      Scenario: Only 4 Way Documents visible, When DN_VIEW_OWN permissions are not assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |4W_APPROVAL_MANAGER|
        And Remove roles
          |roles|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_USER         |
          |DN_ORG_VIEWONLY_USER|
        And Assign at least one LEI with four way document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select max Records per page
        And select four Way from doc type filter
          |filters|
          |4 Way  |
        And Verify list of Four Way document should displayed
          |field| value|
          |Document Type|4 Way|
        And Refresh web page
        And select max Records per page
        And Verify if DN is selected from doc type filter No Record msg should be displayed
          |doc_type|
            |DN|

      @TC-2001
      Scenario: Only DN Documents visible, When 4Way_VIEW_OWN permissions are not assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |DN_DOCUMENT_APPROVER|
        And Remove roles
          |roles|
          |4W_ORG_VIEWONLY_USER|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER|
          |4W_ORG_USER|
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        Then select DN from doc type filter
          |filters|
          |DN     |
        And Verify list of Four Way document should displayed
          |field| value|
          |Document Type|DN|
        Then select DN from doc type filter
          |filters|
          |4 Way  |
        And Verify No Record Found msg should be displayed

      @TC-2002
      Scenario: All Doc type Documents visible, When VIEW_OWN permissions are assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |DN_ORG_USER|
        And Remove roles
          |roles|
          |4W_ORG_VIEWONLY_USER|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER|
          |4W_ORG_USER|
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        Then select DN from doc type filter
          |filters|
          |DN     |
        And Verify list of Four Way document should displayed
          |field| value|
          |Document Type|DN|
        And Verify if DN is selected from doc type filter No Record msg should be displayed
          |doc_type|
          |4 Way  |

      @TC-2003
      Scenario: User able to perform actions when all required permissions are assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_USER         |
          |4W_ORG_VIEWONLY_USER|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_USER         |
          |DN_ORG_VIEWONLY_USER|
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        Then select DN from doc type filter
          |filters|
          |DN     |
        Then click on Document status filter set document status
          |Document_Status|
          |   Enforced    |
        And Verify Edit,Terminate,Download buttons should be visible on listing screen
        And Refresh web page
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |4 Way  |
        Then click on Document status filter set document status
          |Document_Status|
          |   Enforced    |
        And Verify Edit,Terminate,Download buttons should be visible on listing screen

  @TC-2004
      Scenario: Approve/Reject action buttons not visible When permissions are not assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |DN_ORG_USER|
        And Remove roles
          |roles|
          |4W_DOCUMENT_APPROVER|
          |DN_DOCUMENT_APPROVER|
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        And Verify if Document status filter In_approval is set No Record msg should be displayed
          |doc_status |
          |In_approval|

      @TC-2005
      Scenario: Terminate action buttons not visible for 4 Way doc type When 4 Way_TERMINATE permissions are not assigned and DN_TERMINATE permissions are assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_VIEWONLY_USER|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_VIEWONLY_USER|
        And Remove roles
          |roles|
          |4W_ORG_USER|
          |DN_ORG_USER|
        And Assign at least one LEI with four way document type
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |4 Way  |
        Then click on Document status filter set document status and check the responding result
          |Document_Status|
          |   Enforced    |
        And Verify Terminate button should NOT be visible on listing screen

      @TC-2006
      Scenario: Terminate action buttons not visible for DN doc type When DN_TERMINATE permissions are not assigned and 4Way_TERMINATE permissions are assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |DN_ORG_USER|
        And Remove roles
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_USER         |
          |4W_ORG_VIEWONLY_USER|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_VIEWONLY_USER|
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |4 Way  |
        And click on Document status filter set document status
          |Document_Status|
          |Enforced    |
        And Verify Terminate button should NOT be visible on listing screen
        And Refresh web page
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |DN |
        Then click on Document status filter set document status and check the responding result
          |Document_Status|
          |Enforced    |
        And Verify Terminate button should be visible on listing screen

      @TC-2007
      Scenario: Terminate action buttons not visible for DN doc type When TERMINATE permissions are not assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_VIEWONLY_USER|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_VIEWONLY_USER|
        And Remove roles
          |roles|
          |4W_ORG_USER         |
          |DN_ORG_USER         |
        And Assign at least one LEI with four way document type
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |4 Way  |
        Then click on Document status filter set document status and check the responding result
          |Document_Status|
          |Enforced    |
        And Verify Terminate button should NOT be visible on listing screen
        And Refresh web page
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |DN |
        Then click on Document status filter set document status and check the responding result
          |Document_Status|
          |Enforced    |
        And Verify Terminate button should NOT be visible on listing screen

      @TC-2008
      Scenario: Download action button visible for 4 Way doc type
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_USER         |
          |4W_ORG_VIEWONLY_USER|
        And Remove roles
          |roles|
          |DN_ORG_USER|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_VIEWONLY_USER|
        And Assign at least one LEI with four way document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |4 Way  |
        And click on Document status filter set document status
          |Document_Status|
          |Enforced    |
        And Verify Dowload button should be visible for all document

      @TC-2009
      Scenario: Download action button visible for DN doc type
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |DN_ORG_USER|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_VIEWONLY_USER|
        And Remove roles
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_USER         |
          |4W_ORG_VIEWONLY_USER|
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |   DN  |
        And click on Document status filter set document status
          |Document_Status|
          |Enforced    |
        And Verify Dowload button should be visible for all document

      @TC-2010
      Scenario: Edit action button visible for 4 Way doc type for Enforced Documents
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |4W_ORG_USER         |
        And Remove roles
          |roles|
          |DN_ORG_USER|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_VIEWONLY_USER|
        And Assign at least one LEI with four way document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |4 Way  |
        And click on Document status filter set document status
          |Document_Status|
          |Enforced    |
        And Verify edit button is visible for all document

      @TC-2011
      Scenario: Edit action button visible for DN doc type for Enforced Documents
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |DN_ORG_USER|
        And Remove roles
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_USER         |
          |4W_ORG_VIEWONLY_USER|
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |   DN  |
        And click on Document status filter set document status
          |Document_Status|
          |Enforced    |
        And Verify edit button is visible for all document

      @TC-2012
      Scenario: Edit action button visible for 4 Way doc type for Draft Documents
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |4W_ORG_USER         |
        And Remove roles
          |roles|
          |DN_ORG_USER|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_VIEWONLY_USER|
        And Assign at least one LEI with four way document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |4 Way  |
        And click on Document status filter set document status
          |Document_Status|
          |Draft          |
        And Verify edit button is visible for all document

      @TC-2013
      Scenario: Edit action button visible for DN doc type for Draft Documents
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |DN_ORG_USER|
        And Remove roles
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_USER         |
          |4W_ORG_VIEWONLY_USER|
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |   DN  |
        And click on Document status filter set document status
          |Document_Status|
          |Draft          |
        And Verify edit button is visible for all document

      @TC-2014
      Scenario: Edit action button not visible for DN doc type When EDIT_OWN permissions are not assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_VIEWONLY_USER|
        And Remove roles
          |roles|
          |DN_ORG_USER|
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |DN   |
        And click on Document status filter set document status
          |Document_Status|
          |      Draft    |
        And Verify edit button should not visible for document

      @TC-2015
      Scenario: Edit action button not visible for 4Way doc type When EDIT_OWN permissions are not assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_VIEWONLY_USER|
        And Remove roles
          |roles|
          |4W_ORG_USER|
        And Assign at least one LEI with four way document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          | 4 Way  |
        And click on Document status filter set document status
          |Document_Status|
          |Draft          |
        And Verify edit button should not visible for document
        And Refresh web page
        And select four Way from doc type filter
          |filters|
          | 4 Way  |
        And click on Document status filter set document status
          |Document_Status|
          |Enforced       |
        And Verify edit button should not visible for document

      @TC-2016
      Scenario: Delete action button visible for 4 Way doc type for Enforced Documents
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |4W_ORG_USER |
        And Remove roles
          |roles|
          |DN_ORG_USER|
          |DN_DOCUMENT_APPROVER|
          |DN_APPROVAL_MANAGER |
          |DN_ORG_VIEWONLY_USER|
        And Assign at least one LEI with four way document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |4 Way  |
        And click on Document status filter set document status
          |Document_Status|
          | Enforced     |
        And Verify Terminate button is visible for all document

      @TC-2017
      Scenario: Delete action button not visible for 4Way doc type When EDIT_OWN permissions are not assigned
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_VIEWONLY_USER|
        And Remove roles
          |roles|
          |4W_ORG_USER|
        And Assign at least one LEI with four way document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          | 4 Way  |
        And click on Document status filter set document status
          |Document_Status|
          |Draft          |
        And Verify delete button should not visible for document

      @TC-2018
      Scenario: Delete action button visible for DN doc type for Draft Documents
        And User clicks on User management
        And User reaches the User Management screen
        And User will search for the User
          |User|
          |mahesh.shelke@osttra.com|
        And User will reach on the Edit Details screen
        And user will assign role
          |roles|
          |DN_ORG_USER|
        And Remove roles
          |roles|
          |4W_DOCUMENT_APPROVER|
          |4W_APPROVAL_MANAGER |
          |4W_ORG_USER         |
          |4W_ORG_VIEWONLY_USER|
        And Assign at least one LEI with DN document type
        And Click on Submit on role assigning screen
        And User will logout of the application
        When user types in the email id
          |email id|
          |mahesh.shelke@osttra.com|
        And user types in the password and submit
          |password|
          |Dummy@1234|
        When Click on the column selection button
        And select filter and click on apply button verify filter is added on listing screen
          |filter|
          |Document Type|
        And select four Way from doc type filter
          |filters|
          |   DN  |
        And click on Document status filter set document status
          |Document_Status|
          |Draft          |
        And Verify edit button is visible for all document
