@dmsphase2
@document_type=3-way
@smoke
@DMS-1708
Feature: DMS-1708 Assign/Removal of leiOrgTypeDocType on basis of document type wise role

  @TC-1916
  Scenario: Validate Without DN roles, User not able to add DN_LEIsOrg type Mapping
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
       #   user should not be related to osttra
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
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And Verify error msg if user haven't DN roles assign and user is going to select DN doc type
      |document_type|
          |DN |

   @TC-1934
  Scenario:Validate removing DN roles, User not able to add DN_LEIsOrg type Mapping
     Given User is on document listing screen
     And User clicks on User management
     And User reaches the User Management screen
     When User will search for the User
       #   user should not be related to osttra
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
       |DN_ORG_USER|
       |DN_APPROVAL_MANAGER|
       |DN_DOCUMENT_APPROVER|
       |DN_ORG_VIEWONLY_USER|
     And Assign at least one LEI with four way document type
     And Click on Submit on role assigning screen
     And User clicks on User management
     And User reaches the User Management screen
     When User will search for the User
       |User|
       |mahesh.shelke@osttra.com|
     And User will reach on the Edit Details screen
     And Verify error msg if user haven't DN roles assign and user is going to select DN doc type
       |document_type|
       |DN |

     @TC-1917
     Scenario:Validate Without 4 way roles, User not able to add 4 way_LEIsOrg type Mapping
       Given User is on document listing screen
       And User clicks on User management
       And User reaches the User Management screen
       When User will search for the User
       #   user should not be related to osttra
         |User|
         |mahesh.shelke@osttra.com|
       And User will reach on the Edit Details screen
       And user will assign role
         |roles|
         |DN_ORG_USER|
         |DN_APPROVAL_MANAGER|
         |DN_DOCUMENT_APPROVER|
         |DN_ORG_VIEWONLY_USER|
       And Remove roles
         |roles|
         |4W_ORG_VIEWONLY_USER|
         |4W_DOCUMENT_APPROVER|
         |4W_APPROVAL_MANAGER|
         |4W_ORG_USER|
       And Assign at least one LEI with DN document type
       And Click on Submit on role assigning screen
       And User clicks on User management
       And User reaches the User Management screen
       When User will search for the User
         |User|
         |mahesh.shelke@osttra.com|
       And User will reach on the Edit Details screen
       And Verify error msg if user haven't four way roles assign and user is going to select four way doc type
         |document_type|
         |4 Way |

     @TC-1935
     Scenario:Validate removing 4 way roles, User not able to add 4 way_LEIsOrg type Mapping
       Given User is on document listing screen
       And User clicks on User management
       And User reaches the User Management screen
       When User will search for the User
       #   user should not be related to osttra
         |User|
         |mahesh.shelke@osttra.com|
       And User will reach on the Edit Details screen
       And user will assign role
         |roles|
         |DN_ORG_USER|
         |DN_APPROVAL_MANAGER|
         |DN_DOCUMENT_APPROVER|
         |DN_ORG_VIEWONLY_USER|
       And Remove roles
         |roles|
         |4W_ORG_VIEWONLY_USER|
         |4W_DOCUMENT_APPROVER|
         |4W_APPROVAL_MANAGER|
         |4W_ORG_USER|
       And Assign at least one LEI with DN document type
       And Click on Submit on role assigning screen
       And User clicks on User management
       And User reaches the User Management screen
       When User will search for the User
         |User|
         |mahesh.shelke@osttra.com|
       And User will reach on the Edit Details screen
       And Verify error msg if user haven't four way roles assign and user is going to select four way doc type
         |document_type|
         |4 Way |

     @TC-1918
     Scenario:Validate Without DN roles, existing DN_LEIsOrg type Mapping is removed by default
       Given User is on document listing screen
       And User clicks on User management
       And User reaches the User Management screen
       When User will search for the User
       #   user should not be related to osttra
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
         |DN_ORG_USER|
         |DN_APPROVAL_MANAGER|
         |DN_DOCUMENT_APPROVER|
         |DN_ORG_VIEWONLY_USER|
       And Assign at least one LEI with four way document type
       And Click on Submit on role assigning screen
       And User clicks on User management
       And User reaches the User Management screen
       When User will search for the User
         |User|
         |mahesh.shelke@osttra.com|
       And User will reach on the Edit Details screen
       And Verify DN_LEIOrgtype Mapping should NOT Added on user management update screen

  @TC-1919
     Scenario:Validate Without 4 way roles, existing 4 way_LEIsOrg type Mapping is removed by default
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
       #   user should not be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |4W_ORG_USER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And Verify four Way_LEIOrgtype Mapping should NOT Added on user management update screen

    @TC-1920
    Scenario:Validate removing DN_LEIsOrg type Mapping doesn't impacts DN roles
      Given User is on document listing screen
      And User clicks on User management
      And User reaches the User Management screen
      When User will search for the User
       #   user should not be related to osttra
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
        |DN_ORG_USER|
        |DN_APPROVAL_MANAGER|
        |DN_DOCUMENT_APPROVER|
        |DN_ORG_VIEWONLY_USER|
      And Assign at least one LEI with four way document type
      And Click on Submit on role assigning screen
      And User clicks on User management
      And User reaches the User Management screen
      When User will search for the User
        |User|
        |mahesh.shelke@osttra.com|
      And User will reach on the Edit Details screen
      And Verify roles which are already assign should be visible in Selected roles section
        |roles|
        |4W_ORG_VIEWONLY_USER|
        |4W_DOCUMENT_APPROVER|
        |4W_APPROVAL_MANAGER|
        |4W_ORG_USER|

    @TC-1921
    Scenario:Validate removing 4Way_LEIsOrg type Mapping doesn't impacts 4Way roles
      Given User is on document listing screen
      And User clicks on User management
      And User reaches the User Management screen
      When User will search for the User
       #   user should not be related to osttra
        |User|
        |mahesh.shelke@osttra.com|
      And User will reach on the Edit Details screen
      And user will assign role
        |roles|
        |DN_ORG_USER|
        |DN_APPROVAL_MANAGER|
        |DN_DOCUMENT_APPROVER|
        |DN_ORG_VIEWONLY_USER|
      And Remove roles
        |roles|
        |4W_ORG_VIEWONLY_USER|
        |4W_DOCUMENT_APPROVER|
        |4W_APPROVAL_MANAGER|
        |4W_ORG_USER|
      And Assign at least one LEI with DN document type
      And Click on Submit on role assigning screen
      And User clicks on User management
      And User reaches the User Management screen
      When User will search for the User
        |User|
        |mahesh.shelke@osttra.com|
      And User will reach on the Edit Details screen
      And Verify roles which are already assign should be visible in Selected roles section
        |roles|
        |DN_ORG_USER|
        |DN_APPROVAL_MANAGER|
        |DN_DOCUMENT_APPROVER|
        |DN_ORG_VIEWONLY_USER|

    @TC-1936
    Scenario:Validate for Osttra generic roles assigned, all Doctype_LEI_Orgtype is valid(Osttra Users)
      Given User is on document listing screen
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
      And Click on Submit on role assigning screen
      And User clicks on User management
      And User reaches the User Management screen
      When User will search for the User
        |User|
        |maheshshelke@bluepi.in|
      And User will reach on the Edit Details screen
      And Verify user can see document types according assign role
      |Doc_types|
      |DN|
      |4 Way|