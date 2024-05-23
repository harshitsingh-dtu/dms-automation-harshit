@smoke
@document_type=4-way
@document_type=3-way
@approval_group

Feature: DMS-1551 As a user, I should be able to create, edit or view approval groups as per assigned roles and document types

  @TC-1944
  Scenario: Create Approval group functionality- Validate User is able to create When 4 WayCREATE_OWN and 4way_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_APPROVAL_MANAGER|
      |4W_DOCUMENT_APPROVER|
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
    Then User will be on Create new Approval Group screen
    When User fills in the Group name,Organization,Doc type,LEI's,Org type
      | group name |  doc type |  org type |
      | AutomationTest_6May  | 4 Way | Client |
    And Clicks on next
    Then User will redirected to the second screen and add user
      | Email Id |
      | abheek.babel@ihsmarkit.com |
    And User will redirected to the approval group listing screen

  @TC-1945
  Scenario: Create Approval group functionality-Validate the Error when only 4 Way VIEW_OWN and 4way_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |4W_APPROVAL_MANAGER|
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_ORG_VIEWONLY_USER|
      |DN_DOCUMENT_APPROVER|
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
    And User is on Approval Group Screen
    Then Create Approval Group button should not be visible to the user

  @TC-1946
  Scenario: Create Approval group functionality-Validate When DN CREATE_OWN and DN_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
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
    And User will be on Create new Approval Group screen
    Then User fills in the Group name,Organization,Doc type,LEI's,Org type
      | group name |  doc type |  org type |
      | AutomationTest_7May  | DN | EB |
    And Clicks on next
    Then User will redirected to the second screen and add user
      | Email Id |
      | abheek.babel@ihsmarkit.com |
    And User will redirected to the approval group listing screen

  @TC-1947
  Scenario: Create Approval group functionality-Validate When the Error DN VIEW_OWN and DN_LEI_OrgType are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_ORG_VIEWONLY_USER|
      |DN_DOCUMENT_APPROVER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |4W_APPROVAL_MANAGER|
      |4W_DOCUMENT_APPROVER|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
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
      | DN  | CITIGROUP INC. | EB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    And User is on Approval Group Screen
    Then Create Approval Group button should not be visible to the user

  @TC-1948
  Scenario: Create Approval group functionality- Validate the Error in case DN doc type is selected when only 4 Way CREATE_OWN and 4way_LEI_OrgType are assigned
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
    And User will be on Create new Approval Group screen
    Then User fills in the Group name and Organization name
      | group name |
      | AutomationTest_10May |
    And Click on Doc type filter then user should not be able to see DN doc type

  @TC-1949
  Scenario: Create Approval group functionality- Validate the Error in case 4Way doc type is selected when only DN CREATE_OWN and DN_LEI_OrgType are assigned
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
    And User will be on Create new Approval Group screen
    Then User fills in the Group name and Organization name
      | group name |
      | AutomationTest_10May |
    And Click on Doc type filter then user should not be able to see 4 Way doc type

  @TC-1950
  Scenario: Create Approval group functionality- Validate When for both doc types CREATE_OWN and DocType_LEI_OrgType are assigned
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
    And User will be on Create new Approval Group screen
    Then User fills in the Group name and Organization name
      | group name |
      | AutomationTest_10May |
    And Click on Doc type filter then user should be able to see both 4 Way and DN dropdown

  @TC-1951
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
      | 4 Way  | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    And User will be on Create new Approval Group screen
    Then User fills in the Group name,Organization and Doc type
      | group name |  doc type |
      | AutomationTest_10May  | 4 Way |
    And User will select the LEI
      |LEI Name|
      |CITIGROUP INC.|
    Then User should be able to see only assigned LEI

  @TC-1952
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
      | 4 Way  | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |abheek.babel@ihsmarkit.com||Dummy@123456|
    And User will be on Create new Approval Group screen
    Then User fills in the Group name,Organization and Doc type
      | group name |  doc type |
      | AutomationTest_13May  | 4 Way |
    And User will select the LEI
      |LEI Name|
      |ANAND BHAWAN|
    Then No result found should be visible in the select LEI dropdown

  @TC-1964
  Scenario: Listing screen- Validate User is able to see only DN Approval groups when 4Way roles are not assigned and DN roles are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |abheek babel|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |4W_APPROVAL_MANAGER|
      |4W_DOCUMENT_APPROVER|
      |4W_ORG_VIEWONLY_USER|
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
    Then User is on Approval Group Screen
    And User will select the Doc type
      |Doc Type|
      | DN |
    Then User will be able to see corresponding result as per selected doc type
      |field| value|
      |Doc type |DN |

    @TC-1966
    Scenario: Listing screen- Validate User is able to see only 4Way Approval groups when DN roles are not assigned and 4Way roles are assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to assign a role
        |RolesList|
        |4W_APPROVAL_MANAGER|
        |4W_DOCUMENT_APPROVER|
      And User will be able to remove the roles if assigned
        |roles|
        |DN_ORG_USER|
        |DN_APPROVAL_MANAGER|
        |DN_DOCUMENT_APPROVER|
        |DN_ORG_VIEWONLY_USER|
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
      Then User is on Approval Group Screen
      And User will select the Doc type
        |Doc Type|
        | 4 Way |
      Then User will be able to see corresponding result as per selected doc type
        |field| value|
        |Doc type |4 Way |

    @TC-1970
    Scenario: Listing screen- User will see view button for 4Way Approval groups when 4Way EDIT_OWN roles are not assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to assign a role
        |RolesList|
        |DN_APPROVAL_MANAGER|
        |4W_DOCUMENT_APPROVER|
      And User will be able to remove the roles if assigned
        |roles|
        |4W_ORG_USER|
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
        | 4 Way  | CITIGROUP INC. | Client |
      And Clicks on submit button
      Then User should be able to see update message
      And User will logout from the current user
      When User types in the email id and password whose role has been updated
        |email id||password|
        |abheek.babel@ihsmarkit.com||Dummy@123456|
      Then User is on Approval Group Screen
      And User will select the Doc type
        |Doc Type|
        | 4 Way |
      Then View button should be visible as per the selected doc type
        |field | value|
        |Action| View |

    @TC-1971
    Scenario: Listing screen- User will see view button for DN Approval groups when DN EDIT_OWN roles are not assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to assign a role
        |RolesList|
        |4W_DOCUMENT_APPROVER|
        |DN_ORG_VIEWONLY_USER|
      And User will be able to remove the roles if assigned
        |roles|
        |DN_ORG_USER|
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
        | DN  | CITIGROUP INC. | EB |
      And Clicks on submit button
      Then User should be able to see update message
      And User will logout from the current user
      When User types in the email id and password whose role has been updated
        |email id||password|
        |abheek.babel@ihsmarkit.com||Dummy@123456|
      Then User is on Approval Group Screen
      And User will select the Doc type
        |Doc Type|
        | DN |
      Then View button should be visible as per the selected doc type
        |field | value|
        |Action| View |

    @TC-1972
    Scenario: Listing screen- User will see view button for 4Way Approval groups when 4Way EDIT_OWN roles are not assigned and DN_EDIT_OWN roles are assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to assign a role
        |RolesList|
        |DN_ORG_USER|
        |DN_APPROVAL_MANAGER|
      And User will be able to remove the roles if assigned
        |roles|
        |4W_ORG_USER|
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
        | 4 Way  | CITIGROUP INC. | Client |
      And Clicks on submit button
      Then User should be able to see update message
      And User will logout from the current user
      When User types in the email id and password whose role has been updated
        |email id||password|
        |abheek.babel@ihsmarkit.com||Dummy@123456|
      Then User is on Approval Group Screen
      And User will select the Doc type
        |Doc Type|
        | 4 Way |
      Then View button should be visible as per the selected doc type
        |field | value|
        |Action| View |

    @TC-1973
    Scenario: Listing screen- User will see view button for DN Approval groups when DN EDIT_OWN roles are not assigned and 4Way_EDIT_OWN roles are assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to assign a role
        |RolesList|
        |4W_ORG_USER|
        |4W_APPROVAL_MANAGER|
      And User will be able to remove the roles if assigned
        |roles|
        |DN_ORG_USER|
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
        | DN  | CITIGROUP INC. | EB |
      And Clicks on submit button
      Then User should be able to see update message
      And User will logout from the current user
      When User types in the email id and password whose role has been updated
        |email id||password|
        |abheek.babel@ihsmarkit.com||Dummy@123456|
      Then User is on Approval Group Screen
      And User will select the Doc type
        |Doc Type|
        | DN |
      Then View button should be visible as per the selected doc type
        |field | value|
        |Action| View |

    @TC-1974
    Scenario: Listing screen- User will see view button for all Doc type Approval groups when EDIT_OWN roles are not assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to assign a role
        |RolesList|
        |4W_DOCUMENT_APPROVER|
        |DN_ORG_VIEWONLY_USER|
      And User will be able to remove the roles if assigned
        |roles|
        |4W_ORG_USER|
        |4W_APPROVAL_MANAGER|
        |DN_ORG_USER|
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
      And User will search for Existing User
        |User|
        |abheek babel|
      Then User clicks on the Update Button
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
      Then User is on Approval Group Screen
      And User will select the Doc type
        |Doc Type|
        | DN |
      Then View button should be visible as per the selected doc type
        |field | value|
        |Action| View |
      And User will select the Doc type again
        |Doc Type|
        | 4 Way |
      Then View button should be visible as per the selected doc type
        |field | value|
        |Action| View |

    @TC-1975
    Scenario: Listing screen- User will see Edit button for 4Way Approval groups when 4Way EDIT_OWN roles are assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to assign a role
        |RolesList|
        |4W_ORG_USER|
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
        | 4 Way  | CITIGROUP INC. | Client |
      And Clicks on submit button
      Then User should be able to see update message
      And User will logout from the current user
      When User types in the email id and password whose role has been updated
        |email id||password|
        |abheek.babel@ihsmarkit.com||Dummy@123456|
      Then User is on Approval Group Screen
      And User will select the Doc type
        |Doc Type|
        | 4 Way |
      Then View button should be visible as per the selected doc type
        |field | value|
        |Action| Update |

    @TC-1976
    Scenario: Listing screen- User will see Edit button for DN Approval groups when DN EDIT_OWN roles are assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to assign a role
        |RolesList|
        |DN_ORG_USER|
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
        | DN  | CITIGROUP INC. | EB |
      And Clicks on submit button
      Then User should be able to see update message
      And User will logout from the current user
      When User types in the email id and password whose role has been updated
        |email id||password|
        |abheek.babel@ihsmarkit.com||Dummy@123456|
      Then User is on Approval Group Screen
      And User will select the Doc type
        |Doc Type|
        | DN |
      Then View button should be visible as per the selected doc type
        |field | value|
        |Action| Update |

    @TC-1977
    Scenario: Listing screen- User will see Edit button for all Doc type Approval groups when EDIT_OWN roles are assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to assign a role
        |RolesList|
        |4W_ORG_USER|
        |4W_APPROVAL_MANAGER|
        |DN_ORG_USER|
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
      And User will search for Existing User
        |User|
        |abheek babel|
      Then User clicks on the Update Button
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
      Then User is on Approval Group Screen
      And User will select the Doc type
        |Doc Type|
        | DN |
      Then View button should be visible as per the selected doc type
        |field | value|
        |Action| Update |
      And User will select the Doc type again
        |Doc Type|
        | 4 Way |
      Then View button should be visible as per the selected doc type
        |field | value|
        |Action| Update |

    @TC-1982
    Scenario: Create Approval group button Not visible if CREATE_OWN permissions are not assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to remove the roles if assigned
        |roles|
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
      Then User is on Approval Group Screen
      And Create approval group button should not be visible

    @TC-2033
    Scenario: Listing screen- DN doc type should not visible in Doc type dropdown when DN roles are not assigned
      Given User is on the User Onboarding Screen
      When User will search for Existing User
        |User|
        |abheek babel|
      And User clicks on the Update Button
      Then User will be able to see role mapping dropdown
      And User will be able to remove the roles if assigned
        |roles|
        |DN_ORG_USER|
        |DN_APPROVAL_MANAGER|
        |DN_ORG_VIEWONLY_USER|
        |DN_DOCUMENT_APPROVER|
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
      Then User is on Approval Group Screen
      And Click on Doc type filter then user should be able to see both 4 Way and DN dropdown
      Then User will select the Doc type again
        |Doc Type|
        | DN |
      And No Record found should be displayed after selecting DN
































