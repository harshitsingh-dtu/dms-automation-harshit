@smoke
@document_type=4-way
@document_type=3-way

Feature: Requests Document Creation

  @TC-2019 @TC-2027
  Scenario: 'Request Document Creation' button visible when CREATE permissions are not assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |DN_ORG_USER|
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
      |harsh kaushik|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | CITIGROUP INC. | PB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then Request Document Creation button should be visible

  @TC-2020 #Put that case in last
  Scenario: Validate Doc type dropdown data items on Request to Document Creation screen when CREATE and DN doc type permissions are not assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_APPROVAL_MANAGER|
      |4W_DOCUMENT_APPROVER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |DN_ORG_USER|
      |DN_ORG_VIEWONLY_USER|
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
    And User will select Doc type under added LEI column
      |doc type|
      |  4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |harsh kaushik|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then Request Document Creation button should be visible
    When User will click on Request Document Creation button
    And User will click on Doc type filter
    Then User should be able to see only 4 Way in dropdown

  @TC-2021
  Scenario: Validate the elements of Request to Create Document screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |harsh kaushik|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then Request Document Creation button should be visible
    When User will click on Request Document Creation button
    Then User should be able to see corresponding information on Request Document Creation screen

  @TC-2022 #Put that case in last
  Scenario: Validate Doc type dropdown data items on Request to Document Creation screen when CREATE and 4Way doc type permissions are not assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
    And User will be able to remove the roles if assigned
      |roles|
      |DN_ORG_USER|
      |4W_ORG_USER|
      |4W_APPROVAL_MANAGER|
      |4W_DOCUMENT_APPROVER|
      |4W_ORG_VIEWONLY_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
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
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then Request Document Creation button should be visible
    When User will click on Request Document Creation button
    And User will click on Doc type filter
    Then User should be able to see only DN in dropdown

  @TC-2023
  Scenario: Validate Request to Create Document functionality for 4 Way Doc type
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_APPROVAL_MANAGER|
      |4W_DOCUMENT_APPROVER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |harsh kaushik|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then Request Document Creation button should be visible
    When User will click on Request Document Creation button
    Then User will be able to input Doc type on Request Document Creation screen
      |doc type|
      | 4 Way  |
    And User will be able to input Acting As on Request Document Creation screen
    And User will select the parties on Request Document Creation screen and click submit request
      |PrimeBroker-1 |
      |CITIGROUP INC.|
    Then User should be able to see the popup on Request Document Creation screen
    When User will select the reviewer and click submit
    Then User should be able to see message request for document creation
    And User will click on Got it button and redirected to the access request listing screen

  @TC-2024
  Scenario: Validate Acting As dropdown data items on Request to Document Creation screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_APPROVAL_MANAGER|
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |DN_ORG_USER|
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
      |harsh kaushik|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then Request Document Creation button should be visible
    When User will click on Request Document Creation button
    Then User will be able to input Doc type on Request Document Creation screen
      |doc type|
      | 4 Way  |
    And User will click on Acting As and corresponding result should be visible

  @TC-2025
  Scenario: Validate the elements of pop-up after submitting Request to Create Document
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |harsh kaushik|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | CITIGROUP INC. | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then Request Document Creation button should be visible
    When User will click on Request Document Creation button
    Then User will be able to input Doc type on Request Document Creation screen
      |doc type|
      | 4 Way  |
    And User will be able to input Acting As on Request Document Creation screen
    And User will select the parties on Request Document Creation screen and click submit request
      |PrimeBroker-1 |
      |CITIGROUP INC.|
    Then User will be able to validate all the elements present on the popup screen

  @TC-2026
  Scenario: Validate Request to Create Document functionality for DN Doc type
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      | DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |CITIGROUP INC.|
    And User will select Org type under added LEI column
      |org type|
      |PB  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |harsh kaushik|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | CITIGROUP INC. | PB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then Request Document Creation button should be visible
    When User will click on Request Document Creation button
    Then User will be able to input Doc type on Request Document Creation screen
      |doc type|
      | DN |
    And User will be able to input Acting As on Request Document Creation screen
    And User will select the parties for DN on Request Document Creation screen and click submit request
      |PrimeBroker-1 |
      |CITIGROUP INC.|
    Then User should be able to see the popup on Request Document Creation screen
    When User will select the reviewer and click submit
    Then User should be able to see message request for document creation
    And User will click on Got it button and redirected to the access request listing screen















