@smoke
@document_type=4-way
@document_type=3-way
@half2
Feature: DMS-1768 As a user, I should be able to view all requests on the listing screen

  @TC-2049
  Scenario: Documents Access Request option is visible in the side menu
    Given User is on document tab on the side menu
    Then  Documents access request should be visible to the user

  @TC-2050
  Scenario: User able to redirect to Documents Access Request screen
    Given User is on document tab on the side menu
    Then  Documents access request should be visible to the user
    When User clicks on document access request
    Then User will be redirected to documents access request screen

  @TC-2051
  Scenario: Validate all the elements of Documents Access Request screen
    Given User is on document tab on the side menu
    Then  Documents access request should be visible to the user
    When User clicks on document access request
    Then User will be redirected to documents access request screen
    And User will be able to see corresponding information on document access request screen

  @TC-2052
  Scenario: Validate Request ID format on Documents Access Request screen
    Given User is on document tab on the side menu
    Then  Documents access request should be visible to the user
    When User clicks on document access request
    Then User will be redirected to documents access request screen
    And User checks the request ID format on the document access request screen

  @TC-2053
  Scenario: Validate the search functionality on Documents Access Request screen
    Given User is on document tab on the side menu
    Then  Documents access request should be visible to the user
    When User clicks on document access request
    Then User will be redirected to documents access request screen
    When User will input request ID in the search box then corresponding result should be visible
      |Request ID|
      |NDN-288555|

  @TC-2054
  Scenario: Validate the data items for Status dropdown of Documents Access Request screen
    Given User is on document tab on the side menu
    Then  Documents access request should be visible to the user
    When User clicks on document access request
    Then User will be redirected to documents access request screen
    And User will be able to see corresponding information on document access request screen
    When User will click on select status filter
    Then Corresponding results should be visible in the status filter dropdown

  @TC-2055
  Scenario: Validate the Status dropdown functionality of Documents Access Request screen
    Given User is on document tab on the side menu
    Then  Documents access request should be visible to the user
    When User clicks on document access request
    Then User will be redirected to documents access request screen
    And User will be able to see corresponding information on document access request screen
    When User will input value in select status filter
      |Select status|
      |  Rejected  |
    Then User will be able to see corresponding result as per selected status
      |field| value|
      |Status |REJECTED|

    @TC-2056
    Scenario: Validate the data items for Doc type dropdown of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will click on doc type dropdown
      Then Corresponding data items should be visible

    @TC-2057
    Scenario: Validate the Doc type dropdown functionality of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input doc type in doc type filter
        |Doc Type|
        | 4 Way	|
      Then User will be able to see corresponding result as per selected doc type
        |field| value|
        |Doc type |4 Way |

    @TC-2073 @Bug_ID-2639
    Scenario: No DN permissions- Validate the DN Requests not visible on Documents Access Request screen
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
        |DN_ORG_USER|
        |DN_APPROVAL_MANAGER|
        |DN_ORG_VIEWONLY_USER|
        |DN_DOCUMENT_APPROVER|
      And User will select Doc type under added LEI column
        |doc type|
        | 4 Way |
      And User will select LEI Name under added LEI column
        |LEI Name      |
        |ANAND BHAWAN|
      And User will select Org type under added LEI column
        |org type|
        |PB  |
      Then Check if above combination is present or not if present then remove it
        |User|
        |himanshu sharma|
      When User will input LEI Org type and Doc type mapping and click add
        |Doc Type|    LEI Name    |Org Type|
        | 4 Way  | ANAND BHAWAN | PB |
      And Clicks on submit button
      Then User should be able to see update message
      And User will logout from the current user
      When User types in the email id and password whose role has been updated
        |email id||password|
        |himanshusharma@bluepi.in||Dummy@1234|
      Then User is on document tab on the side menu
      And Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      When User will click on doc type dropdown
      Then Corresponding data items should be visible
      When User will input doc type in doc type filter
        |Doc Type|
        | 4 Way	|
      Then User will be able to see corresponding result as per selected doc type
        |field| value|
        |Doc type |4 Way |
      And When user will input doc type in doc type filter again
        |Doc Type|
        | DN |
      Then No Record found should be displayed after selecting DN

    @TC-2074 @Bug_ID-2639
    Scenario: No 4Way permissions- Validate that 4Way Requests not visible on Documents Access Request screen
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
        |4W_APPROVAL_MANAGER|
        |4W_ORG_VIEWONLY_USER|
        |4W_DOCUMENT_APPROVER|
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
      When User will input LEI Org type and Doc type mapping and click add
        |Doc Type|    LEI Name    |Org Type|
        | DN  | CITIGROUP INC. | PB |
      And Clicks on submit button
      Then User should be able to see update message
      And User will logout from the current user
      When User types in the email id and password whose role has been updated
        |email id||password|
        |harsh.kaushik@osttra.com||Dummy@1234|
      Then User is on document tab on the side menu
      And Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      When User will click on doc type dropdown
      Then Corresponding data items should be visible
      When User will input doc type in doc type filter
        |Doc Type|
        | DN	|
      Then User will be able to see corresponding result as per selected doc type
        |field| value|
        |Doc type |DN |
      And When user will input doc type in doc type filter again
        |Doc Type|
        | 4 Way |
      Then No Record found should be displayed on document access listing screen

    @TC-2058 @TC-2059
    Scenario: Validate if Pagination functionality of Documents Access Request screen
      Given User will Navigate to Document Access Request screen
      Then User will redirect to footer of Document Access Request screen
      And User Click on next page button Redirected to next page
      And User Click on previous page button Redirected to previous page
      And User will change record per page Accordingly listing screen data should change
        |Record per page|
        |10             |
        |25             |
        |50             |
        |100            |
      And User will click on Record Per page Dropdown and able to see Per page count option

    @TC-2067
    Scenario: Validate Version ID column is blank for Pending Requests of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input value in select status filter
        |Select status|
        |  Pending  |
      Then User will be able to see corresponding result as per selected status
        |field| value|
        |Status |PENDING|
      And Column should be blank under version ID column

    @TC-2068
    Scenario: Validate Version ID column is blank for Rejected Requests of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input value in select status filter
        |Select status|
        |  Rejected  |
      Then User will be able to see corresponding result as per selected status
        |field| value|
        |Status |REJECTED|
      And Column should be blank under version ID column

    @TC-2069
    Scenario: Validate Version ID is visible for Approved Requests of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input value in select status filter
        |Select status|
        |  Approved  |
      Then User will be able to see corresponding result as per selected status
        |field| value|
        |Status |APPROVED|
      And Version ID should be visible under version id column with proper format

    @TC-2070
    Scenario: Validate Reviewed BY column is blank for Pending Requests of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input value in select status filter
        |Select status|
        |  Pending  |
      Then User will be able to see corresponding result as per selected status
        |field| value|
        |Status |PENDING|
      And Column should be blank under Reviewed by column

    @TC-2071
    Scenario: Validate Reviewed By is visible for Approved Requests of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input value in select status filter
        |Select status|
        |  Approved  |
      Then User will be able to see corresponding result as per selected status
        |field| value|
        |Status |APPROVED|
      And Email should be visible under Reviewed by column with proper format

    @TC-2072
    Scenario: Validate Reviewed By is visible for Rejected Requests of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input value in select status filter
        |Select status|
        |  Rejected  |
      Then User will be able to see corresponding result as per selected status
        |field| value|
        |Status |REJECTED|
      And Email should be visible under Reviewed by column with proper format

    @TC-2075
    Scenario: Validate the Requester filter functionality of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input data in the select requester filter then able to see corresponding results on listing screen

    @TC-2076
    Scenario: Validate the Requester LEI filter functionality of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input data in the select requester LEI filter then able to see corresponding results on listing screen

    @TC-2077
    Scenario: Validate the Reviewer filter functionality of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input data in the select reviewer filter then able to see corresponding results on listing screen

    @TC-2078
    Scenario: Validate the Reviewer LEI filter functionality of Documents Access Request screen
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User will be able to see corresponding information on document access request screen
      When User will input data in the select reviewer LEI filter then able to see corresponding results on listing screen

    @TC-2189
    Scenario: Validate Requests visible to Users of same organisation
      Given User is on the all document screen
      And User will logout from the current user
      When User types in the email id and password
        |email id||password|
        |himanshusharma@bluepi.in||Dummy@1234|
      Then User is on document tab on the side menu
      And  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And Requests should be visible of same organisation as of current user organisation

  @TC-2341
    Scenario: Validate Pagination
      Given User is on document tab on the side menu
      Then  Documents access request should be visible to the user
      When User clicks on document access request
      Then User will be redirected to documents access request screen
      And User can see Showing Page
      And User can see Records Per Page
      And User can see Current Read Count
      And when the User is on the first page then prev button should be disabled
      And when the User is on the last page then next button should be disabled








