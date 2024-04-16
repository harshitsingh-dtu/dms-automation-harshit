@smoke
@document_type=4-way
@document_type=3-way

Feature: DMS-1770 Requests Notification System

  @TC-2032
  Scenario: Validate notification for Request to Create Document functionality for 4 Way Doc type
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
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
      | 4 Way |
    And User will select LEI Name under added LEI column
      |LEI Name    |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|   LEI Name   |Org Type|
      | 4 Way  | ANAND BHAWAN | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    Then Request Document Creation button should be visible
    When User will click on Request Document Creation button
    Then User will be able to input Doc type on Request Document Creation screen
      |doc type|
      | 4 Way |
    And User will input Acting As on Request Document Creation screen
      |Acting as|
      |Client   |
    And User will select the parties for 4 Way on request create document screen and click submit request
      |PrimeBroker-1 | Prime Broker 2 |
      |ANAND BHAWAN  | CITIGROUP INC. |
    Then User should be able to see the popup on Request Document Creation screen
    When User will input reviewer and click submit
      |Select Reviewer|
      |CITIGROUP INC.|
    Then User should be able to see message request for document creation
    And User will click on Got it button and redirected to the access request listing screen
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for request to create document

  @TC-2034
  Scenario: Validate notification for Request to Create Document functionality for DN Doc type
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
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
      |LEI Name    |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |PB  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|   LEI Name   |Org Type|
      | DN  | ANAND BHAWAN | PB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    Then Request Document Creation button should be visible
    When User will click on Request Document Creation button
    Then User will be able to input Doc type on Request Document Creation screen
      |doc type|
      | DN |
    And User will input Acting As on Request Document Creation screen
      |Acting as|
      |PB   |
    And User will select the parties for DN on request create document screen and click submit request
      |PrimeBroker-1 |Executing Broker-1|
      |ANAND BHAWAN  |CITIGROUP INC.    |
    Then User should be able to see the popup on Request Document Creation screen
    When User will input reviewer and click submit
      |Select Reviewer|
      |CITIGROUP INC.|
    Then User should be able to see message request for document creation
    And User will click on Got it button and redirected to the access request listing screen
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    And Click on notification bell icon
    Then Check if User will be able to see notification in the dialogue box for request to create document
