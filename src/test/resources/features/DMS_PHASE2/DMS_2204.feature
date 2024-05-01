@dmsphase2
@document_type=3-way
@smoke
@DMS-2204
Feature: DMS-2204 As a user I should be able to view the list of all USP Rider templates

  @TC-2278
  Scenario:Verify if USP Rider Template is visible in the Navigation Bar
    Given User is on document listing screen
    And Verify user can see USP rider template tab under Groups& Template tab

  @TC-2311
  Scenario:Verify if User is able to redirect to USP Rider Template listing screen
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    Then Verify user is on USP Rider Template listing screen

  @TC-2280 @TC-2356 @TC-2608 @TC-2402
  Scenario:Verify elements on USP Rider Template listing screen
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    Then Verify elements on USP rider template listing screen

  @TC-2609
  Scenario: Verify Standard clause column on USP Rider Template listing screen
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    Then Verify values under Word Clause should true or False

  @TC-2301
  Scenario:Verify Request ID format on USP Rider Template listing screen
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    Then Verify USP rider template ID format

  @TC-2303
  Scenario:Verify Last Updated By format on USP Rider Template listing screen
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
#   Email format
    Then Verify USP rider template Last Updated By format

  @TC-2304
  Scenario:Verify Last Updated On format on USP Rider Template listing screen
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
#   Date time format
    Then Verify USP rider template Last Updated on format

  @TC-2284
  Scenario:Verify default value of listing screen
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    Then Verify default records on USP rider template listing screen

  @TC-2302
  Scenario:Verify Search by Request ID Search box functionality
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
#    Pick random id search and verify
    Then Verify search functionality on USP rider template listing screen by ID

  @TC-2290
  Scenario:Verify search functionality for PB dropdown
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    Then Verify default list under PB dropdown
    And Verify search functionality of PB dropdown

  @TC-2288
  Scenario: Validate default value of PB dropdown should be 10
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    And Verify PB dropdown default list

  @TC-2293
  Scenario:Verify multi select search functionality for PB dropdown
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    And Verify multi select functionality of PB dropdown

  @TC-2286
  Scenario: Validate default value of Client dropdown should be 10
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    And Verify Client dropdown default list

  @TC-2289
  Scenario:Verify search functionality for Client dropdown
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    Then Verify default list under PB dropdown
    And Verify search functionality of Client dropdown

  @TC-2292
  Scenario:Verify multiselect search functionality for Client dropdown
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    And Verify multi select functionality of Client dropdown

  @TC-2285
  Scenario: Validate data items in doc type filter
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    And Verify doc type filters list on USP listing Screen
      |filters|
      |4 Way|
      |DN  |

  @TC-2291
  Scenario:Verify search functionality for Doc type filter
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    And Verify search functionality of Doc type filter
      |filters|
      |4 Way|
      |DN  |

  @TC-2281 @TC-2601
  Scenario:Verify if ORG USER roles are assigned then Create and Update button is visible
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And Remove roles
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |mahesh.shelke@osttra.com|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on USP rider template tab under Groups & Template tab
    Then Verify user is on USP Rider Template listing screen
    And Verify user can see Create new template for USP

  @TC-2282
  Scenario:Verify if Create Update permissions are not assigned then Create and Update button is not visible
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
       #   user should be related to osttra
      |User|
      |maheshshelke@bluepi.in|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
      |4W_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |maheshshelke@bluepi.in|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on USP rider template tab under Groups & Template tab
    Then Verify user is on USP Rider Template listing screen
    And Verify Create new template button for USP should not visible
    And Verify Update button for USP template should not visible


  @TC-2298
  Scenario:Verify if OSTTRA PS USER OSTTRA OP USER roles are assigned Create and Update button for all org should be visible
    Given User is on document screen
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
       #   user should be related to osttra
      |User|
      |maheshshelke@bluepi.in|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |4W_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |maheshshelke@bluepi.in|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on USP rider template tab under Groups & Template tab
    Then Verify user is on USP Rider Template listing screen
    And Verify Create new template button for USP should not visible
    And Verify Update button for USP template should not visible

  @TC-2300
  Scenario:Verify if OSTTRA PS USER OSTTRA OPS USER roles are assigned USP Rider templates of all organizations should be visible
    Given User is on document screen
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
       #   user should be related to osttra
      |User|
      |maheshshelke@bluepi.in|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |4W_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |maheshshelke@bluepi.in|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on USP rider template tab under Groups & Template tab
    Then Verify user is on USP Rider Template listing screen
    And Verify user can see other org Approval Groups
    And Verify user can see other org in PB column USP Rider template

  @TC-2283
  Scenario:Verify if only VIEW permissions are assigned USP Rider templates belonging to Users org should be visible
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        # user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_ORG_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |mahesh.shelke@osttra.com|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on USP rider template tab under Groups & Template tab
    Then Verify user is on USP Rider Template listing screen
    And Verify user can see only own org in PB column USP Rider template

  @TC-2299
  Scenario:Verify if only VIEW permissions are assigned View button should be visible instead of Update button
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        # user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_ORG_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |mahesh.shelke@osttra.com|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on USP rider template tab under Groups & Template tab
    Then Verify user is on USP Rider Template listing screen
    And Verify view button for all USP template should visible

  @TC-2305
  Scenario:Verify if only VIEW permissions are assigned Create New button should Not be visible to the User
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        # user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_ORG_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |mahesh.shelke@osttra.com|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on USP rider template tab under Groups & Template tab
    Then Verify user is on USP Rider Template listing screen
    And Verify Create new template button for USP should not visible

  @TC-2306
  Scenario:Verify if only DOCUMENT APPROVAL MANAGER roles are assigned USP Rider templates should NOT be visible
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        # user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
    And Remove roles
      |roles|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |mahesh.shelke@osttra.com|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    Then Verify USP rider template tab should not visible under Groups & Template tab


  @TC-2307
  Scenario:Verify if VIEW Edit permissions are assigned and no OSTTRA roles are assigned then USP Rider templates belonging to Users org should be visible
    Given User is on document screen
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
       #   user should be related to osttra
      |User|
      |maheshshelke@bluepi.in|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And Remove roles
      |roles|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |maheshshelke@bluepi.in|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on USP rider template tab under Groups & Template tab
    Then Verify user is on USP Rider Template listing screen
    And Verify user can see other org Approval Groups
    And Verify user can see only own org in PB column USP Rider template

  @TC-2309
  Scenario:Verify if only 4 Way ORG USER roles are assigned  then View button is visible for all DN doc type
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        # user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_USER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |mahesh.shelke@osttra.com|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    Then Click on USP rider template tab under Groups & Template tab
    And Update button should be visible corresponding all the four Way USP Rider templates
    And View button should be visible for all the DN doc type USP Rider templates

  @TC-2310
  Scenario:Verify if only DN ORG USER roles are assigned then View button is visible for all 4 Way doc type
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        # user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |mahesh.shelke@osttra.com|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    Then Click on USP rider template tab under Groups & Template tab
    And Update button should be visible corresponding all the DN USP Rider templates
    And View button should be visible for all the four Way doc type USP Rider templates

  @TC-2336
  Scenario:Verify if Create Update permissions are assigned but no PB LEI then Create and Update button is not visible
    Given User is on document screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        # user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |4W_ORG_VIEWONLY_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |mahesh.shelke@osttra.com|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    Then Click on USP rider template tab under Groups & Template tab
    And Verify Create new template button for USP should not visible
    And Verify Update button for USP template should not visible

  @TC-2340
  Scenario: Validate Pagination
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    Then Verify pagination elements
