@smoke
@document_type=4-way
@document_type=3-way
@approval_matrix

Feature: DMS_1552 As a user, I should be able to  create, edit or view approval matrix as per assigned roles and document types

  @TC-1953
  Scenario: Create Approval Matrix functionality- Validate User is able to create When 4 WayCREATE_OWN and 4way_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_APPROVAL_MANAGER|
    And User will select Doc type under added LEI column
      |doc type|
      | 4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |PB  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |abheek babel|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way | CITIGROUP INC. | PB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    Then User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
      |organisation name|LEI filter       |doc type filter|| org type filter |
      |CITIGROUP INC.   |CITIGROUP INC.	   |4 Way     ||PB |
    And User will click on next button on the create approval matrix screen
    Then User will select document action and approval groups
      | Document Action    |
      | NEW DOCUMENT |
    And User will click on submit
    Then User will be redirected to approval matrix listing screen

  @TC-1954
  Scenario: Create Approval Matrix functionality-Validate the Error when 4 Way VIEW_OWN and 4way_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_VIEWONLY_USER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
    And User will select Doc type under added LEI column
      |doc type|
      | 4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |abheek babel|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    And User is on approval matrix listing screen
    Then Create Approval Matrix button should not be visible to the user

  @TC-1955
  Scenario: Create Approval Matrix functionality-Validate When DN CREATE_OWN and DN_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_APPROVAL_MANAGER|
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
      |abheek babel|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN | CITIGROUP INC. | EB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    Then User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields
      |organisation name|LEI filter       |doc type filter|| org type filter |
      |CITIGROUP INC.   |CITIGROUP INC.	   |DN     ||EB |
    And User will click on next button on the create approval matrix screen
    Then User will select document action and approval groups
      | Document Action    |
      | EDIT APPROVAL WORKFLOW |
    And User will click on submit
    Then User will be redirected to approval matrix listing screen

  @TC-1956
  Scenario: Create Approval Matrix functionality-Validate the Error when DN VIEW_OWN and DN_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_ORG_VIEWONLY_USER|
    And User will be able to remove the roles if assigned
      |roles|
      |DN_ORG_USER|
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
      |4W_APPROVAL_MANAGER|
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
      |abheek babel|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | CITIGROUP INC. | EB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    And User is on approval matrix listing screen
    Then Create Approval Matrix button should not be visible to the user

  @TC-1957
  Scenario: Create Approval Matrix functionality- Validate the Error in case DN doc type is selected when 4 Way CREATE_OWN and 4way_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_APPROVAL_MANAGER|
    And User will be able to remove the roles if assigned
      |roles|
      |DN_APPROVAL_MANAGER|
    And User will select Doc type under added LEI column
      |doc type|
      | 4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |abheek babel|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    And User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User can see and able to fill organization filter
      |organisation name|
      |CITIGROUP INC.   |
    And User will click on select doc type
    Then User should not be able to see DN in dropdown

  @TC-1958
  Scenario: Create Approval Matrix functionality- Validate the Error in case 4Way doc type is selected when DN CREATE_OWN and DN_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_APPROVAL_MANAGER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_APPROVAL_MANAGER|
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
      |abheek babel|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | CITIGROUP INC. | EB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    And User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User can see and able to fill organization filter
      |organisation name|
      |CITIGROUP INC.   |
    And User will click on select doc type
    Then User should not be able to see 4 Way in dropdown

  @TC-1960
  Scenario: Create Approval Matrix functionality- Validate When for both doc types CREATE_OWN and DocType_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_APPROVAL_MANAGER|
      |DN_APPROVAL_MANAGER|
    And User will select Doc type under added LEI column
      |doc type|
      | 4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |abheek babel|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    Then User will search for Existing User
      |User|
      |abheek babel|
    And Click on Update button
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
      |abheek babel|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | CITIGROUP INC. | EB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    And User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User can see and able to fill organization filter
      |organisation name|
      |CITIGROUP INC.   |
    And Click on Doc type filter then user should be able to see both 4 Way and DN dropdown

  @TC-1961
  Scenario: Search for assigned LEI, When 4 WayCREATE_OWN and 4way_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_APPROVAL_MANAGER|
    And User will select Doc type under added LEI column
      |doc type|
      | 4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |abheek babel|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    And User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User can see and able to fill organization filter and doc type filter
      |organisation name||doc type filter|
      |CITIGROUP INC.   ||4 Way     |
    And User will select the LEI
      |LEI Name|
      |CITIGROUP INC.|
    Then User should be able to see only assigned LEI

  @TC-1962
  Scenario: Search for an LEI not assigned to User, When 4 WayCREATE_OWN and 4way_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_APPROVAL_MANAGER|
    And User will select Doc type under added LEI column
      |doc type|
      | 4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |abheek babel|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    And User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User can see and able to fill organization filter and doc type filter
      |organisation name||doc type filter|
      |CITIGROUP INC.   ||4 Way     |
    And User will select the LEI
      |LEI Name|
      |ANAND BHAWAN|
    Then No result found should be visible in the select LEI dropdown










