@smoke
@regression
@document_type=4-way
@document_type=3-way
@half2
Feature: DMS-2198 As a user, I should be able to create a new USP Rider template

  @TC-2279
  Scenario: Verify if User is able to redirect to USP Rider Template Create New screen
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen

  @TC-2312 @TC-2604
  Scenario: Verify if elements on USP Rider Template Create New screen
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then Corresponding information should be visible on create new USP Template screen

  @TC-2313
  Scenario: Validate data items in document type dropdown
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    When User will click on select doc type dropdown
    Then Corresponding data should be visible in the doc type dropdown

  @TC-2314
  Scenario: Validate multi select functionality for document type dropdown
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    And User will be able to select both doc types simultaneously in the dropdown

  @TC-2315
  Scenario: Verify search functionality for Document type dropdown
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    Then User will be able to enter doc type and check selection
      |Doc Type|
      |4 Way   |
      |DN      |
      |4 waY   |
      |@$      |

  @TC-2316
  Scenario: Validate data items in PB dropdown
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    And User will enter doc type in the dropdown
    When User will click on PB dropdown
    Then Corresponding data should be visible in the PB dropdown

  @TC-2317
  Scenario: Validate data items in Client dropdown
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    And User will enter doc type in the dropdown
    When User will click on Client dropdown
    Then Corresponding data should be visible in the Client dropdown

  @TC-2318
  Scenario: Validate search functionality for PB dropdown
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    When User will enter doc type in the dropdown
    And User will search LEI in PB dropdown and able to select searched LEI
      |LEI|
      |CITIGROUP INC.|
      |6SHGI4ZSSLCXXQSBB395|
      |CitigRoUp|
      |Cit$gRo@p|

  @TC-2319
  Scenario: Validate search functionality for Client dropdown
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    When User will enter doc type in the dropdown
    And User will search LEI in Client dropdown and able to select searched LEI
      |LEI|
      |ANAND BHAWAN|
      |98450066A1VDEEEFBD98|
      |ANaND BhaWAn|
      |AN@ND Bh@WAn|

  @TC-2320
  Scenario: Verify character limit in PB Contact
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    And  User will Enter input in PB Contact field and Check field accept maximum 100 Character only

  @TC-2322
  Scenario: Verify Option to include your own word clause
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    And Option to include your own word clause should not be selected by default
    When User clicks on checkbox of option to include your own word clause
    Then Text will be displayed in the TextBox of option to include your own word clause
    And When user deselects option to include your own word clause
    Then Data should not reset and user should be able to edit word clause TextBox

  @TC-2323
  Scenario: Verify QA section
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    And User will enter LEI in search and add fund
      |Lei|
      |Automation_test|
    Then User will select all YES options for PB counterparties added
    And Clicks on add icon in search and add fund
    Then Again user will enter LEI in search and add fund
      |Lei|
      |sample_fund|
    And User will select all NO options for PB counterparties added
    And Clicks on add icon in search and add fund
    Then Again user will enter LEI in search and add fund
      |Lei|
      |Dummy Fund|
    And User will select random combination of YES and NO options

  @TC-2324
  Scenario: Verify able to see PB counterparties
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    When User will click on search and add fund dropdown
    Then Corresponding list of LEI or fund should be visible

  @TC-2325
  Scenario: Verify able to search PB counterparties
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    When User will enter LEI in search and add fund dropdown then corresponding results should be visible
      |LEI|
      |ANAND BHAWAN|
      |98450066A1VDEEEFBD98|

  @TC-2326
  Scenario: Verify able to see Add button for PB counterparties
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    When User will enter non existing LEI in search and add fund dropdown
      |Lei|
      |DUMMY LEI|
    Then Add button should be visible

  @TC-2327 @TC-2328
  Scenario: Verify able to add PB counterparties
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    When User will enter LEI in search and add fund
      |Lei|
      |Automation Script|
    And User will be able to see add icon and clicks on add icon
    Then Again user will enter LEI in search and add fund
      |Lei|
      |Sample Test|

  @TC-2320
  Scenario: Verify able to remove PB counterparties
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    When User will enter LEI in search and add fund
      |Lei|
      |Dummy_LEI|
    And User will be able to see add icon and clicks on add icon
    Then Again user will enter LEI in search and add fund
      |Lei|
      |Sample LEI|
    And User will click on delete icon in search and add fund

  @TC-2331
  Scenario: Validate User is able to create USP Rider template
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    And User will select doc type on Create USP Template screen
    And User will select random LEI in PB dropdown on Create USP Template screen
    And User will select random LEI in Client dropdown on Create USP Template screen
    And User will enter PB Contact on Create USP Template screen
      |Contact|
      |76543210|
    And User will insert word clause on Create USP Template screen
    And User will enter LEI in search and add fund
      |Lei|
      |Automation_test|
    And User will select all YES options for PB counterparties added
    And Clicks on Submit Button of Create USP Template screen
    Then User should be redirected to USP Rider Template listing screen and success message of creation should be visible

  @TC-2332
  Scenario: Validate User is able to create USP Rider template With only mandatory fields
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    And User will select doc type on Create USP Template screen
    And User will select random LEI in PB dropdown on Create USP Template screen
    And User will select random LEI in Client dropdown on Create USP Template screen
    And User will enter LEI in search and add fund
      |Lei|
      |Automation_test|
    And User will select all YES options for PB counterparties added
    And Clicks on Submit Button of Create USP Template screen
    Then User should be redirected to USP Rider Template listing screen and success message of creation should be visible

  @TC-2333
  Scenario: Validate User is able to Discard USP Rider template
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    And User will select doc type on Create USP Template screen
    And User will select random LEI in PB dropdown on Create USP Template screen
    And User will select random LEI in Client dropdown on Create USP Template screen
    And User will enter PB Contact on Create USP Template screen
      |Contact|
      |76543210|
    And User will insert word clause on Create USP Template screen
    And User will enter LEI in search and add fund
      |Lei|
      |Automation_test|
    And User will select all YES options for PB counterparties added
    And Clicks on Discard Button of Create USP Template screen
    Then User should be redirected to USP Rider Template listing screen

  @TC-2334
  Scenario: Validate Error displayed while trying to create already existing USP Rider template
    Given User is on USP Rider Template screen
    When User is redirected to USP Rider Template listing screen
    And Clicks on Create New Template button and able to select doc type and select LEI for both PB and Client dropdown
    And User will enter PB Contact on Create USP Template screen
      |Contact|
      |76543210|
    And User will insert word clause on Create USP Template screen
    And User will enter LEI in search and add fund
      |Lei|
      |Automation_test|
    And User will select all YES options for PB counterparties added
    And Clicks on Submit Button of Create USP Template screen
    Then Error message should be displayed informing combination already exists

  @TC-2337
  Scenario: Verify Create functionality if all Doc type Create or Update permissions are assigned but no PB LEI
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |maheshshelke@bluepi.in|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |OSTTRA_OPSUSER|
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User will select org type under added LEI column and remove it
      |org type|
      | PB |
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |maheshshelke@bluepi.in||Dummy@1234|
    And User is on USP Rider Template screen
    Then Create New Template button should not be visible on USP Rider Template listing screen

  @TC-2338
  Scenario: Verify Create functionality if all Doc type Create or Update permissions are assigned but no 4 Way PB LEI
    Given User is on the User Onboarding Screen
    When User will search for Existing User
      |User|
      |maheshshelke@bluepi.in|
    And User clicks on the Update Button
    Then User will be able to see role mapping dropdown
    And User will be able to assign a role
      |RolesList|
      |OSTTRA_OPSUSER|
      |4W_ORG_USER|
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
    When User will input LEI Org type and Doc type mapping and click add
      |Doc Type|    LEI Name    |Org Type|
      | DN  | OSTTRA | PB |
    And User will select Doc type and org type under added LEI column and remove it
      |doc type||org type|
      |4 Way  || PB |
    And User will logout from the current user
    When User types in the email id and password whose role has been updated
      |email id||password|
      |maheshshelke@bluepi.in||Dummy@1234|
    And User is on USP Rider Template screen
    And Clicks on Create New Template button
    Then User should be redirected to create new USP Rider Template screen
    And User will be able to enter doc type and check selection
      |Doc Type|
      |DN   |
    Then User will click on PB dropdown and corresponding result should be visible on Create USP Template screen
    And User will remove DN from doc type dropdown
    And Again User will be able to enter doc type on Create USP Template screen
      |Doc Type|
      |4 Way   |
    Then Again user will click on PB dropdown and no options should be visible













