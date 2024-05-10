@smoke
@regression
@document_type=4-way
@document_type=3-way
@half2
Feature: DMS-2202 As a user, I should be able to view/edit an existing USP Rider template

  @TC-2384
  Scenario: EDIT OWN permissions assigned for all doc types Verify update button is visible on USP Rider Template listing screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then Update button should be visible on USP Rider Template listing screen as per assigned roles
      |field | value|
      |Action| Update |

  @TC-2385 @rerun
  Scenario: EDIT OWN permissions NOT assigned for all doc types Verify update button is NOT visible on USP Rider Template listing screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_APPROVAL_MANAGER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then Update button should not be visible on USP Rider Template listing screen as per assigned roles
      |field | value|
      |Action| View |

  @TC-2386 @rerun
  Scenario: Only VIEW OWN permissions assigned for all doc types Verify view button is visible on USP Rider Template listing screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_VIEWONLY_USER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then View button should be visible on USP Rider Template listing screen as per assigned roles
      |field | value|
      |Action| View |

  @TC-2387 @TC-2605
  Scenario: Validate USP Rider template update screen elements
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And Click on Update button of USP Template listing screen
    Then User should be redirected to update screen and validate elements on update screen of USP Rider template

  @TC-2388
  Scenario: Validate view screen for USP Rider Template screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_VIEWONLY_USER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And Click on View button of USP Template listing screen
    Then User should be redirected to view screen and validate corresponding information on view screen of USP Rider template

  @TC-2389
  Scenario: If 4W VIEW OWN and DN EDIT OWN assigned Verify update button visibility on USP Rider Template listing screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And User will select Doc type on USP Rider listing screen and check results for view button
      |Doc Type|
      | 4 Way |
    And when again user will select Doc type on USP Rider listing screen and check results for update button
      |Doc Type|
      | DN |

  @TC-2390 @rerun
  Scenario: If DN VIEW OWN and 4W EDIT OWN assigned Verify update button visibility on USP Rider Template listing screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
    And User will be able to remove the roles if assigned
      |roles|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And User will select Doc type on USP Rider listing screen and check results for update button
      |Doc Type|
      | 4 Way |
    And when again user will select Doc type on USP Rider listing screen and check results for view button
      |Doc Type|
      | DN |

  @TC-2391
  Scenario: If 4W VIEW OWN and DN EDIT OWN assigned Verify update button visibility for Templates including both 4 Way and DN doc types
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And User will select both Doc type on USP Rider listing screen and check results for view button
      |Doc Type|
      | 4 Way |
      |  DN   |

  @TC-2392 @rerun
  Scenario: If DN VIEW OWN and 4W EDIT OWN assigned Verify update button visibility for templates including both DN and 4 Way doc type
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
    And User will be able to remove the roles if assigned
      |roles|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And User will select both Doc type on USP Rider listing screen and check results for view button
      |Doc Type|
      | 4 Way |
      |  DN   |

  @TC-2393
  Scenario: Validate submit button is disabled if no changes are made on USP Rider template update screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And Click on Update button of USP Template listing screen
    Then Submit button should be disabled on USP template update screen

  @TC-2394
  Scenario: Validate submit button is enabled if changes are made on USP Rider template update screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And Click on Update button of USP Template listing screen
    And Make some changes on USP update screen
      |PB Contact|
      |6743 |
    Then Submit button should be enabled on USP template update screen

  @TC-2395 @TC-2399
  Scenario: Verify popup appears when clicked on submit button on USP Rider template update screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And Click on Update button of USP Template listing screen
    And Make some changes on USP update screen
      |PB Contact|
      |8598  |
    Then Submit button should be enabled on USP template update screen
    And Click on submit button of USP Template update screen
    Then Popup asking to view impacted documents and toast message should be visible on USP Template update screen

  @TC-2396
  Scenario: Verify popup elements when clicked on submit button on USP Rider template update screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And Click on Update button of USP Template listing screen
    And Make some changes on USP update screen
      |PB Contact|
      |8598  |
    Then Submit button should be enabled on USP template update screen
    And Click on submit button of USP Template update screen
    Then Popup asking to view impacted documents and toast message should be visible on USP Template update screen
    And Validate information or feature present on impacted documents popup screen

   @TC-2397
  Scenario: Verify update journey when clicked NO on pop-up after submit button
     Given User is on the User Onboarding Screen
     When User will search for Existing User
       |User|
       |himanshu sharma|
     And User clicks on the Update Button
     Then User will be able to see role mapping dropdown
     And User will be able to assign a role
       |RolesList|
       |4W_ORG_USER|
       |DN_ORG_USER|
     And User will select Doc type under added LEI column
       |doc type|
       |  DN |
     And User will select LEI Name under added LEI column
       |LEI Name      |
       |ANAND BHAWAN|
     And User will select Org type under added LEI column
       |org type|
       |Client  |
     Then Check if above combination is present or not if present then remove it
       |User|
       |himanshu sharma|
     When User will input LEI Org type and Doc type mapping and click add
       |Doc Type|    LEI Name    |Org Type|
       | DN  | ANAND BHAWAN | Client |
     And Clicks on submit button
     And User will logout from the current user
     When User types in the email id and password whose role has been updated
       |email id||password|
       |himanshusharma@bluepi.in||Dummy@1234|
     And Click on USP rider template tab under Groups and Template tab
     Then User will be redirected to USP Rider template listing screen
     And Click on Update button of USP Template listing screen
     And Make some changes on USP update screen
       |PB Contact|
       |8598  |
     And When clicked on submit button then user will be able to see changes for recently updated field

  @TC-2398
  Scenario: Verify update journey when clicked cancel button on update screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And Click on Update button of USP Template listing screen
    And Make some changes on USP update screen
      |PB Contact|
      |5436 |
    And When clicked on cancel button then user will not be able to see changes for recently updated field

  @TC-2400 @TC-2723
  Scenario: Verify update journey when clicked Yes on popup after submit button
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And Click on Update button of USP Template listing screen
    And Make some changes on USP update screen
      |PB Contact|
      |1234 |
    And Click on submit button of USP Template update screen
    Then Popup asking to view impacted documents and toast message should be visible on USP Template update screen
    And Click on Yes button of impacted documents popup screen
    And Validate impacted documents drawer screen
    Then Select document if found and click apply button on impacted documents drawer screen
    Then In case of lite users lite users alert screen should be visible with email option and submit button
    And User will click on submit button of impacted documents drawer screen
    Then User should be redirected to bulk request screen after impacted documents drawer screen

  @TC-2720
  Scenario: If no 4 Way permissions are assigned & DN EDIT OWN assigned Verify update button visibility on USP Rider Template listing screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |DN_ORG_USER|
    And User will be able to remove the roles if assigned
      |roles|
      |4W_ORG_USER|
      |4W_APPROVAL_MANAGER|
      |4W_DOCUMENT_APPROVER|
      |4W_ORG_VIEWONLY_USER|
    And User will select Doc type under added LEI column
      |doc type|
      |  DN |
    And User will select LEI Name under added LEI column
      |LEI Name      |
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And Only DN related USP Rider Templates will be visible correspondence with update button

  @TC-2723
  Scenario: If no DN permissions are assigned and 4W EDIT OWN assigned Verify update button visibility on USP Rider Template listing screen
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |himanshu sharma|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |4W_ORG_USER|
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
      |ANAND BHAWAN|
    And User will select Org type under added LEI column
      |org type|
      |Client  |
    Then Check if above combination is present or not if present then remove it
      |User|
      |himanshu sharma|
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | 4 Way  | ANAND BHAWAN | Client |
    And Clicks on submit button
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |himanshusharma@bluepi.in||Dummy@1234|
    And Click on USP rider template tab under Groups and Template tab
    Then User will be redirected to USP Rider template listing screen
    And Only 4 Way related USP Rider Templates will be visible correspondence with update button














