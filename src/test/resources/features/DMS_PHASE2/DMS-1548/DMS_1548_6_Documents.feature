@dmsphase2
@document_type=3-way
@smoke
@DMS-1548

Feature: DMS-1548 As a user, I should be able to view new roles as per the document type
#=======================================Documents============================================================================

@TC-1856
Scenario:Doc type DN- Validate the role 'DOWNLOAD_ALL' for Document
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
  And Navigate to all document screen
  And Check download button is visible for all enforced docs
    |Document_Status|
    |Enforced    |


@TC-1855
Scenario:Doc type DN- Validate the role 'DOWNLOAD_OWN' for Document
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
  And Verify download button for assigned LEI document
    |Document_Status|filters|
    |Enforced    | DN     |


@TC-1854
Scenario:Doc type DN- Validate the role 'REJECT' for Document
  Given User is on document listing screen
  And User clicks on User management
  And User reaches the User Management screen
  When User will search for the User
        #    user should be related to osttra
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
    |DN_ORG_USER|
    |DN_APPROVAL_MANAGER|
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
  And Verify REJECT button for assigned LEI document
    |Document_Status|filters|
    | In-approval | DN    |


@TC-1853
Scenario:Doc type DN- Validate the role 'APPROVE' for Document
  Given User is on document listing screen
  And User clicks on User management
  And User reaches the User Management screen
  When User will search for the User
        #    user should be related to osttra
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
    |DN_ORG_USER|
    |DN_APPROVAL_MANAGER|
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
  And Verify Approve button for assigned LEI document
    |Document_Status|filters|
    | In-approval | DN    |


@TC-1852
Scenario:Doc type 4 Way- Validate if able to Edit for role 'EDIT_ALL' for Document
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
  And Navigate to all document screen
  And Click on the column selection button
  Then select filter and click on apply button verify filter is added on listing screen
       |filter|
    |Document Type|
  And select DN from doc type filter
    |filters|
    |4 Way  |
  And click on Document status filter set document status and check the responding result
    |Document_Status|
    |Enforced    |
  And Verify edit button is visible for all document

@TC-1851
Scenario:Doc type DN- Validate if able to Edit for role 'EDIT_ALL' for Document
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
  And Navigate to all document screen
  And Click on the column selection button
  Then select filter and click on apply button verify filter is added on listing screen
    |filter|
    |Document Type|
  And select DN from doc type filter
    |filters|
    |DN     |
  And click on Document status filter set document status and check the responding result
    |Document_Status|
    |Enforced    |
  And Verify edit button is visible for all document

#  ======================================================================================================
@TC-1850
Scenario:All Doc type Validate 'TERMINATE_ALL' role for Document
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
  And Verify Terminate  button for assigned LEI document
    |Document_Status|filters|
    |Enforced    | DN     |

@TC-1849
Scenario:Doc type 4Way.Terminate document Validate for role 'TERMINATE_OWN' for Document
  Given User is on document listing screen
  And User clicks on User management
  And User reaches the User Management screen
  When User will search for the User
        #    user should be related to osttra
    |User|
    |mahesh.shelke@osttra.com|
  And User will reach on the Edit Details screen
  And user will assign role
    |roles|
    |4W_ORG_USER|
  And Remove roles
    |roles|
    |4W_ORG_VIEWONLY_USER|
    |4W_DOCUMENT_APPROVER|
    |4W_APPROVAL_MANAGER|
    |DN_ORG_USER|
    |DN_DOCUMENT_APPROVER|
    |DN_APPROVAL_MANAGER|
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
  And Verify Terminate button for assigned LEI four way document
    |Document_Status|filters|
    |Enforced    | 4 Way     |

@TC-1848
Scenario:Doc type DN Terminate document Validate for role 'TERMINATE_OWN' for Document
  Given User is on document listing screen
  And User clicks on User management
  And User reaches the User Management screen
  When User will search for the User
        #    user should be related to osttra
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
    |DN_DOCUMENT_APPROVER|
    |DN_APPROVAL_MANAGER|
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
  And Verify Terminate  button for assigned LEI document
    |Document_Status|filters|
    |Enforced    | DN     |

@TC-1847
Scenario:Validate if Edit button is visible for role 'EDIT_ALL' for Document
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
  And Navigate to all document screen
  Then Select Doc status
    |Document_Status|
    |Enforced  |
  And Verify edit button is visible for all document

  @TC-1846
  Scenario: All Doc type Cancel document Validate for role 'EDIT_OWN' for Document
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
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
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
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
    And Verify cancel button for assigned LEI document
      |Document_Status|filters|
      | In-approval    | DN     |

  @TC-1845
  Scenario: All Doc type Delete document Validate for role 'EDIT_OWN' for Document
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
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
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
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
    And Verify Delete button for assigned LEI document
      |Document_Status|filters|
      | Draft         | DN    |

  @TC-1844
  Scenario: All Doc type Validate if Edit button is visible for role 'EDIT_OWN' for Document
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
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
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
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
    And Verify edit button for assigned LEI document
      |Document_Status|filters|
      | Draft         | DN    |


  @TC-1843
  Scenario: Doc type 4 Way Cancel document Validate for role 'EDIT_OWN' for Document
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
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
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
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
    And Verify Delete button for assigned LEI four way document
      |Document_Status|filters|
      | Draft         | 4 Way |


  @TC-1842
  Scenario: Doc type 4Way Delete document Validate for role 'EDIT_OWN' for Document
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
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
    And Verify Delete button for assigned LEI four way document
      |Document_Status|filters|
      | Draft         | 4 Way |

  @TC-1841
  Scenario: Doc type 4 Way.Validate if Edit button is visible for role 'EDIT_OWN' for Document
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |4W_ORG_USER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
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
    And Verify edit button for assigned LEI four way document
      |Document_Status|filters|
      | Enforced      | 4 Way |

  @TC-1840
  Scenario: Doc type DN.Cancel document Validate for role 'EDIT_OWN' for Document
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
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
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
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
    And Verify cancel button for assigned LEI document
      |Document_Status|filters|
      | In-approval   | DN    |

  @TC-1839
  Scenario: Doc type DN.Delete document Validate for role 'EDIT_OWN' for Document
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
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
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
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
    And Verify Delete button for assigned LEI document
      |Document_Status|filters|
      | Draft         | DN    |

  @TC-1838
  Scenario: Doc type DN.Validate if Edit button is visible for role 'EDIT_OWN' for Document
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
        #    user should be related to osttra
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
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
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
    And Verify edit button for assigned LEI document
      |Document_Status|filters|
      |Enforced       | DN    |

  @TC-1837
    Scenario:Validate the role 'VIEW_ALL' for Document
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
    And Navigate to all document screen
    And Click on the column selection button
    Then select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
    And select DN from doc type filter
      |filters|
      |   DN  |
    And Check that only DN doc list is present
      |field| value|
      |Document Type|DN |
    And Refresh web page
    And select four Way from doc type filter
      |filters|
      |4 Way |
    And Check that only four Way doc list is present
      |field| value|
      |Document Type|4 Way |

#    @TC-1836
#    Scenario: All Doc type Validate the role 'VIEW_OWN' for Document
#    @TC-1835
#    Scenario: Doc type- 4 way Validate the role 'VIEW_OWN' for Document
#    @TC-1834
#    Scenario: Doc type- DN Validate the role 'VIEW_OWN' for Document

  @TC-1833
      Scenario:Doc type 4way Validate the role 'CREATE_OWN' for Document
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
      And Assign at least one LEI with four way document type
      And Click on Submit on role assigning screen
      And User will logout of the application
      When user types in the email id
        |email id|
        |maheshshelke@bluepi.in|
      And user types in the password and submit
        |password|
        |Dummy@1234|
      And Navigate to all document screen
      And User clicks on Create New Document
      And Verify document types on create page
        |filters|
        |4 Way|
        |DN|
      And select four way doc type
          |filters |
          |4 Way|
      And Select Acting As on create page
          |Acting_As |
          |PB|
      And Verify Prime Broker one , Clients one , Prime Broker two , Clients two filters are visible

  @TC-1832
  Scenario:Doc type- DN Validate the role 'CREATE_ALL' for Document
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
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
  And User will logout of the application
  When user types in the email id
    |email id|
    |maheshshelke@bluepi.in|
  And user types in the password and submit
    |password|
    |Dummy@1234|
  And Navigate to all document screen
  And User clicks on Create New Document
  And Verify document types on create page
    |filters|
    |4 Way|
    |DN|
  And select four way doc type
    |filters |
    |DN|
  And Select Acting As on create page
    |Acting_As |
    |EB|
    And Verify Prime Broker one , Clients one , Executing Broker one filters are visible

    @TC-1831
    Scenario: Doc type- 4way Validate the role 'CREATE_OWN' for Document
      Given User is on document listing screen
      And User clicks on User management
      And User reaches the User Management screen
      When User will search for the User
        #    user should be related to osttra
        |User|
        |mahesh.shelke@osttra.com|
      And User will reach on the Edit Details screen
      And user will assign role
        |roles|
        |4W_ORG_USER|
      And Remove roles
        |roles|
        |4W_ORG_VIEWONLY_USER|
        |4W_DOCUMENT_APPROVER|
        |4W_APPROVAL_MANAGER|
        |DN_ORG_USER|
        |DN_DOCUMENT_APPROVER|
        |DN_APPROVAL_MANAGER|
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
      And Navigate to all document screen
      And User clicks on Create New Document
      And Verify document types on create page
        |filters|
        |4 Way|
      And select four way doc type
        |filters |
        |4 Way|
      And Select Acting As on create page
        |Acting_As |
        |PB|
      And Verify Prime Broker one , Clients one , Prime Broker two , Clients two filters are visible

    @TC-1830
    Scenario:Doc type- DN Validate the role 'CREATE_OWN' for Document
      Given User is on document listing screen
      And User clicks on User management
      And User reaches the User Management screen
      When User will search for the User
        # user should be related to osttra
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
        |DN_DOCUMENT_APPROVER|
        |DN_APPROVAL_MANAGER|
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
      And Navigate to all document screen
      And User clicks on Create New Document
      And Verify document types on create page
        |filters|
        |DN|
      And select four way doc type
        |filters |
        |DN|
      And Select Acting As on create page
        |Acting_As |
        |PB|
      And Verify Prime Broker one , Clients one , Executing Broker one filters are visible
