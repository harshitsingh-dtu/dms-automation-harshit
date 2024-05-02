@smoke
@document_type=4-way
@document_type=3-way

Feature: DMS-1706 Authenticate document type wise role

  @TC-1880
  Scenario: Doc type DN- Validate 'EDIT_ALL' role for Approval groups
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
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    And User is on Approval Group Screen
    Then User will search for the random approval group name and click update
    Then User will redirected to the second screen and add user
      | Email Id |
      | app_svc_user@osttra.com |
    And User will redirected to the approval group listing screen
    Then Again user will search for the random approval group of other organisation name and click update
    Then User will redirected to the second screen and add user
      | Email Id |
      | app_svc_user@osttra.com |
    And User will redirected to the approval group listing screen

  @TC-1879
  Scenario: Doc type DN- Validate 'EDIT_OWN' role for Approval groups
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_USER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    And User is on Approval Group Screen
    Then User will search for the random approval group name and click update
    Then User will redirected to the second screen and add user
      | Email Id |
      | abheek.babel@ihsmarkit.com |
    And User will redirected to the approval group listing screen

  @TC-1876
  Scenario: Doc type DN- Validate 'CREATE_ALL' role for Approval groups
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
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User will be on Create new Approval Group screen
    When User fills in the Group name,Organization,Doc type,LEI's,Org type
      |  doc type |  org type |
      | DN | EB |
    And Clicks on next
    Then User will redirected to the second screen and add user
      | Email Id |
      | app_svc_user@osttra.com |
    And User will redirected to the approval group listing screen

  @TC-1875
  Scenario: Doc type DN- Validate 'CREATE_OWN' role for Approval groups
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_APPROVAL_MANAGER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User will be on Create new Approval Group screen
    When User fills in the Group name,Organization,Doc type,LEI's,Org type
      |  doc type |  org type |
      | DN | EB |
    And Clicks on next
    Then User will redirected to the second screen and add user
      | Email Id |
      | app_svc_user@osttra.com |
    And User will redirected to the approval group listing screen

  @TC-1922
  Scenario: Doc type DN- Validate for 'CREATE_OWN' role, User is not able to create Approval groups for other Organizations
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_APPROVAL_MANAGER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User will be on Create new Approval Group screen
    And User fills in the Group name and Organization
      |Organization name|
      |OSTTRA |
    Then No options should be visible in the dropdown

  @TC-1924
  Scenario: Doc type DN- Validate Create Approval Group functionality when User has 'VIEW_OWN' but not 'CREATE_OWN'
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_VIEWONLY_USER|
    And User will be able to remove a role
      |roles|
      |DN_APPROVAL_MANAGER|
      |4W_APPROVAL_MANAGER|
    And User will click on Submit Button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User is on Approval Group Screen
    And Create approval group button should not be visible

  @TC-1925
  Scenario: Doc type DN- Validate Create Approval Group functionality when User has 'VIEW_OWN' but not 'EDIT_OWN'
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_VIEWONLY_USER|
    And User will be able to remove a role
      |roles|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User will click on Submit Button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User is on Approval Group Screen
    And User will search for the approval group name
      |Group Name|
      |AutomationTest_7May|
    Then View button should be visible to the user

  @TC-1886
  Scenario: Doc type DN- Validate 'EDIT_ALL' role for Approval Matrix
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
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on approval matrix listing screen
    Then User will search for the random approval matrix and click update
    Then User will select document action and approval groups
      | Document Action    |
      | Edit Limit Increase |
    And User will click on submit
    Then User will be redirected to approval matrix listing screen
    Then Again user will search for the random approval matrix of other organisation and click update
    Then User will select document action and approval groups
      | Document Action    |
      | Remove Currency |
    And User will click on submit
    Then User will be redirected to approval matrix listing screen

  @TC-1885
  Scenario: Doc type DN- Validate 'EDIT_OWN' role for Approval Matrix
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_USER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on approval matrix listing screen
    Then User will search for the random approval matrix and click update
    Then User will select document action and approval groups
      | Document Action    |
      | Apply USP Rider |
    And User will click on submit
    Then User will be redirected to approval matrix listing screen

  @TC-1882
  Scenario: Doc type DN- Validate 'CREATE_ALL' role for Approval Matrix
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
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
      |organisation name|LEI filter       |doc type filter|| org type filter |
      |CITIGROUP INC.   |CITIGROUP INC.	   |DN     ||EB |
    And User will click on next button on the create approval matrix screen
    Then User will select document action and approval groups
      | Document Action    |
      | EDIT ENFORCEMENT RULES |
    And User will click on submit
    Then User will be redirected to approval matrix listing screen

  @TC-1881
  Scenario: Doc type DN- Validate 'CREATE_OWN' role for Approval Matrix
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_APPROVAL_MANAGER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
      |organisation name|LEI filter       |doc type filter|| org type filter |
      |ANAND BHAWAN   |ANAND BHAWAN	   |DN     ||PB |
    And User will click on next button on the create approval matrix screen
    Then User will select document action and approval groups
      | Document Action    |
      | EDIT APPROVAL WORKFLOW |
    And User will click on submit
    Then User will be redirected to approval matrix listing screen

  @TC-1926
  Scenario: Doc type DN- Validate for 'CREATE_OWN' role, User is not able to create Approval Matrix for other Organizations
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_APPROVAL_MANAGER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User will search for the organization
      |organisation name|
      |  ANAND BHAWAN  |
    Then No options should be visible in the dropdown

  @TC-1928
  Scenario: Doc type DN- Validate Create Approval Matrix functionality when User has 'VIEW_OWN' but not 'CREATE_OWN'
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_VIEWONLY_USER|
    And User will be able to remove a role
      |roles|
      |DN_APPROVAL_MANAGER|
      |4W_APPROVAL_MANAGER|
    And User will click on Submit Button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User is on approval matrix listing screen
    And Create Approval Matrix button should not be visible to the user

  @TC-1929
  Scenario: Doc type DN- Validate Create Approval Matrix functionality when User has 'VIEW_OWN' but not 'EDIT_OWN'
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_VIEWONLY_USER|
    And User will be able to remove a role
      |roles|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User will click on Submit Button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User is on approval matrix listing screen
    And User will search for the approval matrix
      |Approval matrix|
      | CITIGROUP INC. |
    Then View button should be visible to the user

  @TC-1873
  Scenario: Doc type DN- Validate 'EDIT_OWN' role for Document Template
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |app_svc_user@osttra.com|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_USER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |app_svc_user@osttra.com||dummy_pass|
    Then User will go to Document template screen
    And Search for random document template on document template listing screen and click update
    Then User clicks on enforcement rules tab on document template update screen
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Immediate        |Schedule           |3     |Hours  |
    And User will click on the next button and reached the Legal term Screen
    And User will enter terms in Legal Terms
      | Legal Terms |
      | Sample test |
    Then User will be redirected to document template listing screen

  @TC-1870
  Scenario: Doc type DN- Validate 'CREATE_ALL' role for Document Template
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |maheshshelke@bluepi.in|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |maheshshelke@bluepi.in||Dummy@1234|
    Then User will go to Document template screen
    And User will be redirected to create screen after clicking create New template button
    Then User input details to create a new Document Template
      | Template Name    | Organisation | Doc Type |
      | TestSampleTemp_Apr10th | OSTTRA       | DN    |
    And User will click next and gets redirected to other create screen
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
    Then User will be redirected to document template listing screen

  @TC-1869
  Scenario: Doc type DN- Validate 'CREATE_OWN' role for Document Template
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |maheshshelke@bluepi.in|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_USER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |maheshshelke@bluepi.in||Dummy@1234|
    Then User will go to Document template screen
    And User will be redirected to create screen after clicking create New template button
    Then User input details to create a new Document Template
      | Template Name    | Organisation | Doc Type |
      | SampleTemp_Apr12th | OSTTRA       | DN    |
    And User will click next and gets redirected to other create screen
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
    Then User will be redirected to document template listing screen

  @TC-1931
  Scenario: Doc type DN- Validate for 'CREATE_OWN' role, User is not able to create Document Template for other Organizations
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_USER|
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User will go to Document template screen
    And User will be redirected to create screen after clicking create New template button
    Then User will enter Template name and search for organization
      | Template Name    | Organisation |
      | SampleTemp_10DEC | ANAND BHAWAN |
    Then No options should be visible in the dropdown

  @TC-1932
  Scenario: Doc type DN- Validate Create Document Template functionality when User has 'VIEW_OWN' but not 'CREATE_OWN'
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_VIEWONLY_USER|
    And User will be able to remove a role
      |roles|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User will click on Submit Button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User will go to Document template screen
    And Create New Template button should not be visible

  @TC-1933
  Scenario: Doc type DN- Validate Create Document Template functionality when User has 'VIEW_OWN' but not 'EDIT_OWN'
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role belongs to DN if not assigned
      |RolesList|
      |DN_ORG_VIEWONLY_USER|
    And User will be able to remove a role
      |roles|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User will click on Submit Button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User will go to Document template screen
    And User will search for the document template
      | Document Name    |
      | template_test	 |
    Then View button should be visible to the user





















