@dmsphase2
@document_type=3-way
@smoke
  @DMS-1769

Feature: DMS-1769 Requests Approve/Reject Document Creation
Background:
  Given User is on document listing screen

  @TC-2101
  Scenario:Approval Request option is visible in the side menu if User has CREATE permissions
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |users|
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
    And Verify Approval Request tab should be visible

  @TC-2190
  Scenario: Approval Request option NOT visible in the side menu if User has NO CREATE permissions
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Verify Approval Request tab should not visible

  @TC-2104
  Scenario:User able to redirect to Approval Access Request screen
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
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Verify user is on Approval Access Request screen

  @TC-2088
  Scenario:Validate all the elements of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Verify elements on Approval Access Request screen

  @TC-2093
  Scenario:Validate Request ID format on Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Verify request id format



  @TC-2094
  Scenario:Validate the search functionality on Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Validate Request ID search functionality on Approval Access Request screen

  @TC-2096
  Scenario:Validate the data items for Status dropdown of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Validate status filters on Approval Access Request screen
    |status_filters|
    |Approved |
    |Rejected |
    |pending |

  @TC-2099
  Scenario:Validate the Status dropdown functionality of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Select status and verify corresponding results
      |status_filters|
      |Approved |

  @TC-2082
  Scenario:Validate the data items for Doc type dropdown of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
#    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Click on the Doc type dropdown and validate doc types
        |doc_types|
        |DN       |
        |4 Way    |

  @TC-2083
  Scenario:Validate the Doc type dropdown functionality of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Select Doc type and verify corresponding results
      |doc_types|
      |DN       |

  @TC-2087 @DMS-2573 # Bug
  Scenario:No DN permissions- Validate the DN Requests not visible on Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
#    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |4W_ORG_USER|
    And Remove roles
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |mahesh.shelke@osttra.com|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on the Approval Access Request
    And Select Doc type and verify corresponding results
      |doc_types|
      |4 Way    |
    And Refresh web page
    And verify results if roles are not assign and trying to search that doc type
      |doc_types|
      |DN       |

  @TC-2092 @DMS-2573 # Bug
  Scenario:No 4Way permissions- Validate that 4Way Requests not visible on Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
#    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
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
    And Click on the Approval Access Request
    And Select Doc type and verify corresponding results
      |doc_types|
      |DN    |
    And Refresh web page
    And verify results if roles are not assign and trying to search that doc type
      |doc_types|
      |4 Way|

  @TC-2098
  Scenario:Validate if Pagination elements visible of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
#    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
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
    And Click on the Approval Access Request
    And Verify pagination elements


  @TC-2102
  Scenario:Validate if Pagination functionality of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
#    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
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
    And Click on the Approval Access Request
    And Verify pagination elements
    And change items per page selection to fifty

  @TC-2105
  Scenario:Validate Version ID column is blank for Pending Requests of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Select status and verify corresponding results
      |status_filters|
      |Pending |
    And Verify if Pending status is selected document versions should be blank

  @TC-2106
  Scenario:Validate Version ID column is blank for Rejected Requests of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Select status and verify corresponding results
      |status_filters|
      |Rejected |
    And Verify if Rejected status is selected document versions should be blank

  @TC-2107
  Scenario:Validate Version ID is visible for Approved Requests of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Select status and verify corresponding results
      |status_filters|
      |Approved |
    And Verify if Approved status is selected verify document version ID

  @TC-2108
  Scenario:Validate Reviewed BY column is blank for Pending Requests of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Select status and verify corresponding results
      |status_filters|
      |Pending |
    And Verify if Pending status is selected Reviewed BY should be blank

  @TC-2084
  Scenario:Validate Reviewed By is visible for Approved Requests of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Select status and verify corresponding results
      |status_filters|
      |Approved |
# Email format check
    And Verify if Approved status is selected verify Reviewed BY column

  @TC-2086
  Scenario:Validate Reviewed By is visible for Rejected Requests of Approval Access Request screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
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
    And Click on the Approval Access Request
    And Select status and verify corresponding results
      |status_filters|
      |Rejected |
#    Email format check
    And Verify if Rejected status is selected verify Reviewed BY

#  @TC-2196
#  Scenario:Reviewer is able to see Notification upon Approval/Rejection of Request
#    And User clicks on User management
#    And User reaches the User Management screen
#    When User will search for the User
#        #    user should not be related to osttra
#      |User|
#      |mahesh.shelke@osttra.com|
#    And User will reach on the Edit Details screen
#    And user will assign role
#      |roles|
#      |4W_ORG_VIEWONLY_USER|
#      |4W_DOCUMENT_APPROVER|
#      |4W_APPROVAL_MANAGER|
#      |DN_APPROVAL_MANAGER|
#      |DN_DOCUMENT_APPROVER|
#      |DN_ORG_VIEWONLY_USER|
#    And Remove roles
#      |roles|
#      |DN_ORG_USER|
#      |4W_ORG_USER|
#    And Assign at least one LEI with DN document type
#    And Assign at least one LEI with four way document type
#    And Click on Submit on role assigning screen
#    And User will logout of the application
#    When user types in the email id
#      |email id|
#      |mahesh.shelke@osttra.com|
#    And user types in the password and submit
#      |password|
#      |Dummy@1234|
#    And Click on the Approval Access Request and select status pending
#      |status_filters|
#      |PENDING |
#    And Verify Approve or reject button should be present for pending requests
#    And Click on Approve or reject button
#    And verify notification
#
#  @TC-2197
#  Scenario:Requester is able to see Notification upon Approval/Rejection of Request
#-----------------------------------
