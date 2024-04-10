@dmsphase2
@document_type=3-way
@smoke
@DMS-1548

Feature: DMS-1548 As a user, I should be able to view new roles as per the document type
#=======================================Product Group==============================================
      @TC-1868
      Scenario:Doc type DN- Validate 'EDIT_ALL' role for product group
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
        And User is on the Dashboard page and navigate to Product Group
        And select max Records per page
        And Verify update button is enabled for all product groups
        And User will select product groups belongs to User's parent org and click update button for it
        And User will add product line and Submit
        And select max Records per page
        And User will select product groups which is not belongs to User's parent org and click update button for it
        Then User will add product line and Submit
        Then Check User is on product groups listing screen

      @TC-1867
      Scenario:Doc type DN- Validate 'EDIT_OWN' role for product group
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
        And User is on the Dashboard page and navigate to Product Group
        And Verify update button is enabled for all product groups
        And User will select product groups belongs to User's parent org and click update button for it
        Then User will add product line and Submit
        Then Check User is on product groups listing screen

        @TC-1865
         Scenario:Doc type DN- Validate 'VIEW_OWN' role for product group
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
          And User is on the Dashboard page and navigate to Product Group
          And select max Records per page
          And Verify update button is enabled for all product groups
          Then Verify user can see product groups of other Orgs

  @TC-1864
  Scenario:Doc type DN- Validate 'CREATE_ALL' role for product group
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
    And User is on the Dashboard page and navigate to Product Group
    And User clicks on Create Product Group
    And Enter Product group name
      |product_groups_name|
      |Product_grp_by_TC_1864__|
    And Select Organisation Name for Product group
    Then User will add product line and Submit
    Then Check User is on product groups listing screen


  @TC-1863
  Scenario:Doc type DN- Validate 'CREATE_OWN' role for product group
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
    And User is on the Dashboard page and navigate to Product Group
    And User clicks on Create Product Group
    And Enter Product group name
      |product_groups_name|
      |Product_grp_by_TC_1864__|
    And Select Organisation Name for Product group
    Then User will add product line and Submit
    Then Check User is on product groups listing screen


  @TC-1866
      Scenario:Doc type DN- Validate 'VIEW_ALL' role for product group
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
        And User is on the Dashboard page and navigate to Product Group
        And select max Records per page
        And Verify update button is enabled for all product groups
        Then Verify user can see product groups of other Orgs
