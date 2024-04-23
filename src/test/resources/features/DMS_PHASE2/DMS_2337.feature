@dmsphase2
@document_type=3-way
@smoke
@DMS-2337
Feature: DMS-2337 Enhance USP Rider Template Listing Screen with Document Count and Detailed Pop-up View

#  @TC-2356 ----->done in DMS_2204 @TC-2280
#  Scenario:	Verify if Doc count column is visible in USP Rider Template listing screen

  @TC-2359
  Scenario:	Verify if impacted documents drawer is visible on USP Rider Template listing screen
    Given User is on document screen
    And Click on USP rider template tab under Groups & Template tab
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify impacted documents are visible under Related Documents count
    And Refresh web page
    Then Select doc type on USP listing screen
      |filters|
      |DN|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify impacted documents are visible under Related Documents count

  @TC-2360
  Scenario:	Verify impacted documents drawer elements for USP Rider Template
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify elements on Impacted Documents screen

  @TC-2361
  Scenario:	Verify impacted documents elements if EDIT_OWN USP Rider permissions not assigned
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    And Click on USP rider template tab under Groups & Template tab
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify Apply should not visible on Impacted Documents screen
    And Refresh web page
    Then Select doc type on USP listing screen
      |filters|
      |DN|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify Apply should not visible on Impacted Documents screen

  @TC-2362
  Scenario:	Verify format for impacted documents drawer columns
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify doc ID format for impacted documents drawer
    And Verify doc version id format for impacted documents drawer
    And Verify USP id format for impacted documents drawer
    And Verify Last Updated on format for impacted documents drawer
    And Verify doc status should be enforced format for impacted documents drawer

  @TC-2363
  Scenario:	Verify Doc type filter data items for impacted documents drawer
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify Doc type filter data items for impacted documents drawer
      |filters|
      |4 Way|
      | DN  |



  @TC-2364
  Scenario:	Verify Doc type filter functionality for impacted documents drawer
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify Doc type filter data items for impacted documents drawer
      |filters|
      |4 Way|
      | DN  |
    And Select doc type four way for impacted documents drawer verify corresponding result
      |filters|
      |4 Way|
    And Refresh web page
    Then Select doc type on USP listing screen
      |filters|
      | DN  |
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Select doc type DN for impacted documents drawer verify Search query corresponding result
      |filters|
      |DN|
    And Refresh web page
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
      | DN  |
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Select both doc type for impacted documents drawer verify Search query corresponding result
      |filters|
      |4 Way|
      | DN  |

  @TC-2365
  Scenario:	Verify list of impacted documents for DN doc type USP Rider Template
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |DN|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Select doc type four way for impacted documents drawer
      |filters|
      |4 Way|
    And Verify No Record Found msg should be displayed

  @TC-2366
  Scenario:	Verify list of impacted documents for 4 Way doc type USP Rider Template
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Select doc type four way for impacted documents drawer
      |filters|
      |DN|
    And Verify No Record Found msg should be displayed

  @TC-2367
  Scenario:	Verify Search box for impacted documents drawer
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify search functionality by ID on Impacted Documents screen

  @TC-2369
  Scenario:	Verify close button functionality for impacted documents drawer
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify Close button on Impacted Documents screen
    And Verify user is on USP Rider Template listing screen

  @TC-2370
  Scenario:	Verify Apply button functionality for impacted documents drawer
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify Apply USP template functionality

  @TC-2371
  Scenario:	Validate when check box is enabled for impacted documents drawer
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify Document ID search box and check box is enable if USP update status is not Up to date

  @TC-2373
  Scenario:	Verify pop-up opens for hyperlinks on impacted documents drawer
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify New Update button under USP update status on Impacted Documents screen

  @TC-2374
  Scenario:	Verify version compare pop-up elements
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
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    Then Select doc type on USP listing screen
      |filters|
      |4 Way|
    And Search template which have more then zero Related Documents count
    And Click on template Related Documents count
    And Verify user is on Impacted Documents screen
    And Verify New Update button under USP update status on Impacted Documents screen
    And Verify elements on compare page of USP template
