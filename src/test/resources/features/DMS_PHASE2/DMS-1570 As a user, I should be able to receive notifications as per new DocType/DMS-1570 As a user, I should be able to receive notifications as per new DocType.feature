@smoke
@document_type=4-way
@document_type=3-way
@notifications

Feature: As a user, I should be able to receive notifications as per new DocType

  @TC-1789
  Scenario: A new role is given to the User
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
    Then User check the notification
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    And Click on notification bell icon
    Then Check if User will be able to see the notification in the dialogue box for assigning a role

  @TC-1790
  Scenario: An existing role is removed from the User
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    And User will be able to remove a role
      |roles|
      |4W_APPROVAL_MANAGER|
      |DN_ORG_USER|
    And User will click on Submit Button
    Then User check the notification
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    And Click on notification bell icon
    Then Check if User will be able to see the notification in the dialogue box for removing a role

  @TC-1791
  Scenario: LEI_OrgType is added to a user
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    And User will select Doc type under added LEI column
      |doc type|
      | DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |EB  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |harsh kaushik|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | CITIGROUP INC. | EB |
    And User will click on Submit Button
    Then User check the notification
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    And Click on notification bell icon
    Then Check if User will be able to see the notification in the dialogue box for adding a LEI

  @TC-1792
  Scenario: LEI_OrgType is removed from a user
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |EB  |
    And User remove the mapping
    And User will click on Submit Button
    Then User check the notification
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |EB  |
    Then No Record found should be displayed in the added LEI column
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    And Click on notification bell icon
    Then Check if User will be able to see the notification in the dialogue box for removing a LEI

  @TC-1794
  Scenario: User Status is turned to InActive in Docs
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User change the status of toggle button
    Then User should be able to see notification popup to inactivate the user
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then Check if User will be able to get the notification when trying to login with inactive user


  @TC-1793
  Scenario: User Status is turned to Active in Docs
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User change the status of toggle button
    Then User should be able to see notification popup to activate the user
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    And Click on notification bell icon
    Then Check if User will be able to see the notification in the dialogue box for activating the user

  @TC-1795
  Scenario: Assigned LEI_OrgType status is turned to Lite
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |maheshshelke@bluepi.in|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role if not assigned
      |RolesList|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      | DN |
    And User will select LEI Name under added LEI column
      |LEI Name|
      |OSTTRA|
    And User will select Org type under added LEI column
      |org type|
      |PB  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |maheshshelke@bluepi.in|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | OSTTRA | PB |
    And User will click on Submit Button
    Then User check the notification
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |maheshshelke@bluepi.in||Dummy@1234|
    Then User will check mapped legal entity, Org type and click on organisations- Online
      |Org Type|
      |   PB   |
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for the status change

  @TC-1796
  Scenario: Assigned LEI_OrgType status is turned to Online
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |maheshshelke@bluepi.in|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role if not assigned
      |RolesList|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      | DN |
    And User will select LEI Name under added LEI column
      |LEI Name|
      |OSTTRA|
    And User will select Org type under added LEI column
      |org type|
      |PB  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |maheshshelke@bluepi.in|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | OSTTRA | PB |
    And User will click on Submit Button
    Then User check the notification
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |maheshshelke@bluepi.in||Dummy@1234|
    Then User will check mapped legal entity, Org type and click on organisations- Lite
      |Org Type|
      |   PB   |
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for the status change

  @TC-1797 @TC-1799 #Need to change the data of approval matrix before run
  Scenario: The user is added to an Approval Group
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh.kaushik@osttra.com	|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_USER|
      |DN_DOCUMENT_APPROVER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User will be on Create new Approval Group screen
    Then User fills in the Group name,Organization,Doc type,LEI's,Org type
      | group name |  doc type |  org type |
      | AutomationTest_2Apr  | DN |  EB |
    And Clicks on next
    Then User will redirected to the second screen and add user to approval group
    And User will redirected to the approval group listing screen
    And Click on notification bell icon
    Then Check if User will be able to get the notification in the dialogue box for adding a user to the approval group
    When User is on approval matrix listing screen
    Then User clicks on create approval matrix button
    And  User will be able to see and fill organization filter,LEI filter,org type filter,doc type filter in all the fields
      |doc type||org type|
      |DN      ||EB  |
    And User will click on next button
    Then User will select document action and approval groups
      | Document Action |
      | NEW DOCUMENT    |
    And User will click on submit
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for adding the approval group to the approval matrix

  @TC-1798 @TC-1800 #Need to set data according to the previous TC #Bug in last step in notification for removing approval group from approval matrix
  Scenario: The user is removed from an Approval Group
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh.kaushik@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_USER|
      |DN_DOCUMENT_APPROVER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User will be on Create new Approval Group screen
    Then User fills in the Group name,Organization,Doc type,LEI's,Org type
      | group name |  doc type |  org type |
      | AutomationTest_27Mar  | DN |  EB |
    And Clicks on next
    Then User will redirected to the second screen and add user to approval group
    And User will redirected to the approval group listing screen
    And User will search for the approval group name and click update
      | Group Name |
      | AutomationTest_27Mar |
    Then User will be redirected to the update screen of the Approval group
    And Remove previously added user and Submit
    And Click on notification bell icon
    Then Check if User will be able to get the notification in the dialogue box for removing a user from the approval group
    When User is on approval matrix listing screen
    Then User search for the organisation name
    And User will select the LEI filter, Doc type and Org type filter on approval matrix listing screen
      |doc type|| org type |
      |  DN    ||EB	   |
    And Click on Update button
    Then User will search for the Approval Group to be removed from Approval Matrix and remove it
      |Document Action|approval groups|
      |NEW DOCUMENT   | AutomationTest_2Apr |
    And User will click on submit
    Then User search for the organisation name
    And User will select the LEI filter, Doc type and Org type filter on approval matrix listing screen
      |doc type||org type |
      |  DN    ||EB	      |
    And Click on Update button
    Then User should not be able to see removed approval group on update screen
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for removing the approval group from the approval matrix

  @TC-1801
  Scenario: A new document draft is created where the user belongs to at least one participant
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
      |DN_ORG_USER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
    Then user is able to see corresponding parties
    And User will select parties all required parties
      |PrimeBroker-1 |
      |OSTTRA|
    And User will select document template from document template dropdown
      |Document template |
      |template_test     |
    And user will click on next button and redirected to edit document screen
    And user is able to see approval workflow tab and their respective information
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |NEW DOCUMENT              |1                |
      |Initiator         |EDIT APPROVAL WORKFLOW    |2                |
    And User will click on Save As Draft button
    #Didn't redirect on document listing screen
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for saving the document as draft

  @TC-1806
  Scenario: Document comes for approval where one of the approval groups the user belongs to is involved in the current approval sequence
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
    Then user is able to see corresponding parties
    And User will select parties all required parties
      |PrimeBroker-1 |
      |OSTTRA|
    And User will select document template from document template dropdown
      |Document template |
      |template_test     |
    And user will click on next button and redirected to edit document screen
    And user is able to see approval workflow tab and their respective information
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |NEW DOCUMENT              |1                |
      |Initiator         |EDIT APPROVAL WORKFLOW    |2                |
    And user will click on next button and redirected to Enforcement rule tab.
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Immediate        |Schedule           |3     |Hours  |
    And User will click on the next button and reached the Legal term Screen
    And User will enter terms in Legal Terms
      | Legal Terms |
      | Sample test |
    And User add Auth line in Auth Scope
    * User will select the Auth Product Group
      | Auth Product Group |
      |Sample_test1|
    * User will add the Currencies group
      | Currencies Group |
      |sample_currency2|
    * User will input the Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select the tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    * User will click on Add Auth Line and click Next
    And User select limits in Limit Scope
    * User will input the Calculation Type
      | Calculation Type |
      | NOP              |
    * User will input the Limit Value
      | Limit Value |
      | 2           |
    * User will input the Netting Type
      | Netting Type |
      | Greater      |
    * User will input the Delta
      | Delta |
      | No    |
    * User will input the Product family
      | Product Family |
      | Cash           |
    * User will input the Exclude CLS from calculation
      | Exclude CLS |
      | No          |
    And User will click on preview and submit button
    Then User should be able to check notification for in approval
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for in approval

  @TC-1809 #Change document version ID before every run
  Scenario: The document gets Approved where the user belongs to one of the participants
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on the all document screen
    When User set the filter on document screen
      |filter|
      |In-approval|
    And User set the filter for Doc type
      |doc type|
      | DN |
    And Search for document version ID
      |document version ID|
      |DN-879035-A-001|
    Then User will click on approval button
    And User will select Acting as on Approve confirmation popup
    And User will select the approval group on confirmation popup and click approve
    Then User will check notification for document approval
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |maheshshelke@bluepi.in||Dummy@1234|
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for approving the document

  @TC-1811 #Change document version ID before every run
  Scenario: The document gets Approved where the user(who Approved) belongs to one of the participants
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on the all document screen
    When User set the filter on document screen
      |filter|
      |In-approval|
    And User set the filter for Doc type
      |doc type|
      | DN |
    And Search for document version ID
      |document version ID|
      |DN-774519-A-001|
    Then User will click on approval button
    And User will select Acting as on Approve confirmation popup
    And User will select the approval group on confirmation popup and click approve
    Then User will check notification for document approval
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for approving the document

  @TC-1810 #Change document version ID before every run
  Scenario: The document gets Rejected where the user(Who Rejected) belongs to one of the participants
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on the all document screen
    When User set the filter on document screen
      |filter|
      |In-approval|
    And User set the filter for Doc type
      |doc type|
      | DN |
    And Search for document version ID
      |document version ID|
      |DN-879035-A-001|
    Then User will click on reject icon
    And User will select Acting as on Reject confirmation popup
    And User will select the approval group on confirmation popup and click reject
    Then User will check notification for document rejected
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for rejecting the document

  @TC-1812 #Change document version ID before every run
  Scenario: The document gets Rejected where the user belongs to one of the participants
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on the all document screen
    When User set the filter on document screen
      |filter|
      |In-approval|
    And User set the filter for Doc type
      |doc type|
      | DN |
    And Search for document version ID
      |document version ID|
      |DN-879035-A-001|
    Then User will click on reject icon
    And User will select Acting as on Reject confirmation popup
    And User will select the approval group on confirmation popup and click reject
    Then User will check notification for document rejected
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |maheshshelke@bluepi.in||Dummy@1234|
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for rejecting the document

  @TC-1813 #Need to change document version ID before every run
  Scenario: The document gets Cancelled where the user belongs to one of the participants
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on the all document screen
    When User set the filter on document screen
      |filter|
      |In-approval|
    And User set the filter for Doc type
      |doc type|
      | DN |
    And Search for document version ID
      |document version ID|
      |DN-853527-A-001|
    Then User click on Cancel icon and select yes
    Then User check the notification for document cancelled
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for cancelling the document

  @TC-1814
  Scenario: The document gets Enforced where the user belongs to one of the participants
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Enforced|
    And User set the filter for Doc type
      |doc type|
      | DN |
    And Search for document version ID
      |document version ID|
      |DN-718087-A-001|
    And User will click on Edit icon
    Then User will select Acting as on Enforced confirmation popup
    And User will select Action type and click submit
      |Action type|
      |EDIT DOCUMENTS|
    When user will click on next button and redirected to enforcement rule page
    Then User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Immediate        |Schedule           |4     |Hours  |
    And User will click on the next button and reached the Legal term Screen
    And User will click on preview and submit button
    Then User will search for document version ID
      |document version ID|
      |DN-718087-A-001|
    And User should see the document in approved state
    #Directly go to the enforced state
    Then User will wait till the document changes to enforced state
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for enforcing the document

  @TC-1815 #Bug in notification for terminating the document
  Scenario: The document gets Terminated where the user belongs to one of the participants
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Enforced|
    And User set the filter for Doc type
      |doc type|
      | DN |
    And Search for document version ID
      |document version ID|
      |DN-567394-A-001|
    Then User will click on terminate icon
    And User will select Acting as on Terminate confirmation popup and submit
    Then User check the notification for document terminated
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for terminating the document





