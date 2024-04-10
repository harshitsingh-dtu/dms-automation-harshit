@dmsphase2
@document_type=3-way
@smoke
@DMS-1548

Feature: DMS-1548 As a user, I should be able to view new roles as per the document type
#=======================================Currency==============================================
       @TC-1862
       Scenario:Doc type DN- Validate 'EDIT_ALL' role for Currency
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
         And User is on the Dashboard page and navigate to Currency Group
         And select max Records per page
         And Verify update button is enabled for all Currency groups
         And User will select Currency groups belongs to User's parent org and click update button for it
         And Remove Currency from currency group and submit

       @TC-1861
       Scenario:Doc type DN- Validate 'EDIT_OWN' role for Currency
         Given User is on document listing screen
         And User clicks on User management
         And User reaches the User Management screen
         When User will search for the User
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
           |DN_APPROVAL_MANAGER|
           |DN_DOCUMENT_APPROVER|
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
         And User is on the Dashboard page and navigate to Currency Group
         And User will select Currency groups belongs to User's parent org and click update button for it
         And Remove Currency from currency group and submit

       @TC-1860
       Scenario:Doc type DN- Validate 'VIEW_ALL' role for Currency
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
         And User is on the Dashboard page and navigate to Currency Group
         And select max Records per page
         And Verify update button is enabled for all Currency groups

       @TC-1859
       Scenario:Doc type DN- Validate 'VIEW_OWN' role for Currency
         Given User is on document listing screen
         And User clicks on User management
         And User reaches the User Management screen
         When User will search for the User
           |User|
           |mahesh.shelke@osttra.com|
         And User will reach on the Edit Details screen
         And user will assign role
           |roles|
           |DN_ORG_VIEWONLY_USER|
         And Remove roles
           |roles|
           |4W_ORG_VIEWONLY_USER|
           |4W_DOCUMENT_APPROVER|
           |4W_APPROVAL_MANAGER|
           |4W_ORG_USER|
           |DN_ORG_USER|
           |DN_APPROVAL_MANAGER|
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
         And User is on the Dashboard page and navigate to Currency Group
         And select max Records per page
         And Verify update button is enabled for all Currency groups
         And Verify user can see Currency groups of other Orgs


  @TC-1858
       Scenario:Doc type DN- Validate 'CREATE_ALL' role for Currency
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
         And User is on the Dashboard page and navigate to Currency Group
         And Click on create Currency Group button
         And Enter currencies group name
         |currencies_group_name|
         |currencies_group_by_TC_1858__|
         And Select Organisation Name for Currency group
         And Select Organisation Name for Product group
         And Select currencies click on submit button

       @TC-1857
       Scenario:Doc type DN- Validate 'CREATE_OWN' role for Currency
         Given User is on document listing screen
         And User clicks on User management
         And User reaches the User Management screen
         When User will search for the User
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
           |DN_APPROVAL_MANAGER|
           |DN_DOCUMENT_APPROVER|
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
         And User is on the Dashboard page and navigate to Currency Group
         And Click on create Currency Group button
         And Enter currencies group name
           |currencies_group|
           |currencies_group_by_TC_1857__|
         And Select Organisation Name for Currency group
         And Select Organisation Name for Product group
         And Select currencies click on submit button
