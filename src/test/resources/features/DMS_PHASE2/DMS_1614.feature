@smoke
@document_type=4-way
@document_type=3-way

Feature: DMS-1614 As a user, I should be to validate the creation of document as per the permission changes.

  @TC-2028
  Scenario: Validate Document Create functionality for DN, When 4 Way Create are assigned and DN CREATE are not
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
      |DN_DOCUMENT_APPROVER|
    And User will be able to remove the roles if assigned
      |roles|
      |DN_ORG_USER|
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
      |  DN  | CITIGROUP INC. | EB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |harsh.kaushik@osttra.com||Dummy@1234|
    Then User will click on Create new document
    Then User will be able to input Doc type on Request Document Creation screen and request to create new document would be visible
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

  @TC-2029
  Scenario: Validate Document Create functionality for 4Way, When DN Create are assigned and 4Way CREATE are not
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |harsh kaushik|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_ORG_USER|
      |4W_DOCUMENT_APPROVER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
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
    Then User will click on Create new document
    Then User will be able to input Doc type on Request Document Creation screen and request to create new document would be visible
      |doc type|
      | 4 Way |
    And User will be able to input Acting As on Request Document Creation screen
    And User will select the parties on Request Document Creation screen and click submit request
      |PrimeBroker-1 |
      |CITIGROUP INC.|
    Then User should be able to see the popup on Request Document Creation screen
    When User will select the reviewer and click submit
    Then User should be able to see message request for document creation
    And User will click on Got it button and redirected to the access request listing screen

  @TC-2030
  Scenario: Validate Document Create Functionality, When 4Way CREATE and DN VIEW permissions are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
      |DN_ORG_VIEWONLY_USER|
    And User will be able to remove the roles if assigned
      |roles|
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
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | ANAND BHAWAN | Client |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    Then User will click on Create new document
    And User will click on Doc type filter
    Then User should be able to see only 4 Way in dropdown
    Then User will be able to input Doc type on create new document screen
      |doc type|
      | 4 Way |
    And User will be able to input Acting As on Request Document Creation screen
    And User will select the parties on create new document screen
      |PrimeBroker-1 |
      |ANAND BHAWAN|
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

  @TC-2031
  Scenario: Validate Document Create Functionality, When DN CREATE and 4Way VIEW permissions are assigned
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      | DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |EB  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI, Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | EB |
    And Clicks on submit button
    Then User should be able to see update message
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    Then User will click on Create new document
    Then User will be able to input Doc type on create new document screen
      |doc type|
      | 4 Way |
    And User will be able to see request to create new document text
    Then User will be able to input Doc type on create new document screen
      |doc type|
      | DN |
    And User will be able to input Acting As on Request Document Creation screen
    And User will select parties all required parties
      |PrimeBroker-1 |
      |ANAND BHAWAN|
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




