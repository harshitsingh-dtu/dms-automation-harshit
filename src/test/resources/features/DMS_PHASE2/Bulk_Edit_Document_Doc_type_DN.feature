@document_type=3-way
@smoke
@Bulk_Edit_Document_Doc_type_DN
@half1
Feature:Bulk Edit Document Doc type- DN
  Background:
    Given User is on document listing screen

  @TC-1777
  Scenario:Verify Bulk Action button visible
    When User able to see bulk action button

  @TC-1778
 Scenario:Verify the item list in Bulk Action
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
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
    And User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate

  @TC-1779
  Scenario:Validate the Approve dialogue box elements in Bulk Action
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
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
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action Approve button
    And Verify elements for Bulk Action Approve popup

  @TC-1780
  Scenario:Validate the Edit dialogue box elements in Bulk Action
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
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
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action edit button
    And Verify elements for Bulk Action edit popup


  @TC-1781
  Scenario:Validate the Reject dialogue box elements in Bulk Action
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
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
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action Reject button
    And Verify elements for Bulk Action Reject popup

  @TC-1782
  Scenario:Validate the Terminate dialogue box elements in Bulk Action
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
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
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action Terminate button
    And Verify elements for Bulk Action Terminate popup

  @TC-1783
  Scenario:Validate the Approve Bulk Action screen
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |app_svc_user@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |app_svc_user@osttra.com|
    And user types in the password and submit
      |password|
      |dummy_pass|
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action Approve button
    And Verify elements for Bulk Action Approve popup
    And Select document type DN Approve on popup
    And Select Acting As on popup
    And Select Approval group on popup
    And Click on next button for Bulk Action Approve popup
    And Verify elements Approve bulk action
      |columns_list|
      |Document Version |
      |Document Status|
      |Document Type|
      |Allowed Currencies|
      |Document Action|
      |Initiator|
      |Last Updated On (Local Time)|
      |Last Updated On (UTC Time)|
      |Last Updated By|
      |PB-1 LEI Name|
      |PB-1 LEI ID|
      |PB-2 LEI Name|
      |PB-2 LEI ID|
      |Client-1 LEI Name|
      |Client-1 LEI ID|
      |Client-2 LEI Name|
      |Client-2 LEI ID|
      |EB-1 LEI ID|
      |EB-1 LEI Name|

  @TC-1784
  Scenario:Validate the Reject Bulk Action screen
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |app_svc_user@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |app_svc_user@osttra.com|
    And user types in the password and submit
      |password|
      |dummy_pass|
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action Reject button
    And Verify elements for Bulk Action Reject popup
    And Select document type DN Reject on popup
    And Select Acting As on popup
    And Select Approval group on popup
    And Click on next button for Bulk Action Reject popup
    And Verify elements Reject bulk action
      |columns_list|
      |Document Version |
      |Document Status|
      |Document Type|
      |Allowed Currencies|
      |Document Action|
      |Initiator|
      |Last Updated On (Local Time)|
      |Last Updated On (UTC Time)|
      |Last Updated By|
      |PB-1 LEI Name|
      |PB-1 LEI ID|
      |PB-2 LEI Name|
      |PB-2 LEI ID|
      |Client-1 LEI Name|
      |Client-1 LEI ID|
      |Client-2 LEI Name|
      |Client-2 LEI ID|
      |EB-1 LEI ID|
      |EB-1 LEI Name|

  @TC-1785
  Scenario:Validate the Edit Bulk Action screen
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |app_svc_user@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |app_svc_user@osttra.com|
    And user types in the password and submit
      |password|
      |dummy_pass|
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action edit button
    And Verify elements for Bulk Action edit popup
    And Select document type DN edit on popup
    And Select Acting As on popup
    And Select action type on popup
    |action_type|
    |REMOVE PRODUCTS|
    And Click on next button for Bulk Action edit popup
    And Verify elements for edit bulk action
      |columns_list|
      |Document Version |
      |Document Status|
      |Document Type|
      |Allowed Currencies|
      |Document Action|
      |Initiator|
      |Last Updated On (Local Time)|
      |Last Updated On (UTC Time)|
      |Last Updated By|
      |PB-1 LEI Name|
      |PB-1 LEI ID|
      |PB-2 LEI Name|
      |PB-2 LEI ID|
      |Client-1 LEI Name|
      |Client-1 LEI ID|
      |Client-2 LEI Name|
      |Client-2 LEI ID|
      |EB-1 LEI ID|
      |EB-1 LEI Name|


  @TC-1786 @fail
  Scenario:Validate the Terminate Bulk Action screen
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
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
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action Terminate button
    And Verify elements for Bulk Action Terminate popup
    And Select document type DN on Terminate popup
    And Select Acting As on popup
    And Click on next button for Bulk Action Terminate popup
    And Verify elements for Terminate bulk action
    |columns_list|
  |Document Version |
  |Document Status|
  |Document Type|
  |Allowed Currencies|
  |Document Action|
  |Initiator|
  |Last Updated On (Local Time)|
  |Last Updated On (UTC Time)|
  |Last Updated By|
  |PB-1 LEI Name|
  |PB-1 LEI ID|
  |PB-2 LEI Name|
  |PB-2 LEI ID|
  |Client-1 LEI Name|
  |Client-1 LEI ID|
  |Client-2 LEI Name|
  |Client-2 LEI ID|
  |EB-1 LEI ID|
  |EB-1 LEI Name|

  @TC-1788
  Scenario:Validate the Approve Bulk Action functionality
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |app_svc_user@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |app_svc_user@osttra.com|
    And user types in the password and submit
      |password|
      |dummy_pass|
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action Approve button
    And Verify elements for Bulk Action Approve popup
    And Select document type DN Approve on popup
    And Select Acting As on popup
    And Select Approval group on popup
    And Click on next button for Bulk Action Approve popup
    And Verify elements Approve bulk action
      |columns_list|
      |Document Version |
      |Document Status|
      |Document Type|
      |Allowed Currencies|
      |Document Action|
      |Initiator|
      |Last Updated On (Local Time)|
      |Last Updated On (UTC Time)|
      |Last Updated By|
      |PB-1 LEI Name|
      |PB-1 LEI ID|
      |PB-2 LEI Name|
      |PB-2 LEI ID|
      |Client-1 LEI Name|
      |Client-1 LEI ID|
      |Client-2 LEI Name|
      |Client-2 LEI ID|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
  And Click on the Check box for the documents that needs to be Approve
  And Click on Approve button

  @TC-1900
  Scenario:Validate the Reject Bulk Action functionality
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |app_svc_user@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |app_svc_user@osttra.com|
    And user types in the password and submit
      |password|
      |dummy_pass|
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action Reject button
    And Verify elements for Bulk Action Reject popup
    And Select document type DN Reject on popup
    And Select Acting As on popup
    And Select Approval group on popup
    And Click on next button for Bulk Action Reject popup
    And Verify elements Reject bulk action
      |columns_list|
      |Document Version |
      |Document Status|
      |Document Type|
      |Allowed Currencies|
      |Document Action|
      |Initiator|
      |Last Updated On (Local Time)|
      |Last Updated On (UTC Time)|
      |Last Updated By|
      |PB-1 LEI Name|
      |PB-1 LEI ID|
      |PB-2 LEI Name|
      |PB-2 LEI ID|
      |Client-1 LEI Name|
      |Client-1 LEI ID|
      |Client-2 LEI Name|
      |Client-2 LEI ID|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
  And Click on the Check box for the documents that needs to be Reject
  And Click on Reject button

  @TC-1901 @fail
  Scenario:Validate the Terminate Bulk Action functionality
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |mahesh.shelke@osttra.com|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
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
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action Terminate button
    And Verify elements for Bulk Action Terminate popup
    And Select document type DN on Terminate popup
    And Select Acting As on popup
    And Click on next button for Bulk Action Terminate popup
    And Verify elements for Terminate bulk action
      |columns_list|
      |Document Version |
      |Document Status|
      |Document Type|
      |Allowed Currencies|
      |Document Action|
      |Initiator|
      |Last Updated On (Local Time)|
      |Last Updated On (UTC Time)|
      |Last Updated By|
      |PB-1 LEI Name|
      |PB-1 LEI ID|
      |PB-2 LEI Name|
      |PB-2 LEI ID|
      |Client-1 LEI Name|
      |Client-1 LEI ID|
      |Client-2 LEI Name|
      |Client-2 LEI ID|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
    And Click on the Check box for the documents that needs to be Terminate
    And Click on Terminate button

  @TC-1902 @fail
  Scenario:Validate the Edit Bulk Action functionality
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |maheshshelke@bluepi.in|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And Remove roles
      |roles|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |maheshshelke@bluepi.in|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    When User able to see bulk action button
    And Click on Bulk Action button
    Then User is able to see Bulk Actions list Approve,Reject,Edit,Terminate
    And Click on the Bulk Action edit button
    And Verify elements for Bulk Action edit popup
    And Select document type DN edit on popup
    And Select Acting As on popup
    And Select action type on popup
      |action_type|
      |EDIT LIMIT |
    And Click on next button for Bulk Action edit popup
    And Verify elements for edit bulk action
      |columns_list|
      |Document Version |
      |Document Status|
      |Document Type|
      |Allowed Currencies|
      |Document Action|
      |Initiator|
      |Last Updated On (Local Time)|
      |Last Updated On (UTC Time)|
      |Last Updated By|
      |PB-1 LEI Name|
      |PB-1 LEI ID|
      |PB-2 LEI Name|
      |PB-2 LEI ID|
      |Client-1 LEI Name|
      |Client-1 LEI ID|
      |Client-2 LEI Name|
      |Client-2 LEI ID|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
    And Click on the Check box for the documents that needs to be edit
    And Click on Next button
    And Edit EDIT LIMIT
#    And Click on Submit for Approval button for bulk action

