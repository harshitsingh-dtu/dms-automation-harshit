@smoke
@document_type=3-way
@approval_matrix

Feature: Approval Matrix DocType UI Change

  @TC-1596
  Scenario: Validation of Doc type column on Approval Matrix Listing screen
    Given User is on approval matrix listing screen
    Then User will be able to see create approval matrix button
    And User will be able to see search bar
    And User will be able to see organization name, LEIs name, org type, doc type, created on, action
    And User will be able to see Update button
    And User will be able to see select LEI, Org type and Doc type filter

  @TC-1660
  Scenario: validation of create new Approval Matrix screen
    Given User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User should be able to see all information on the create new approval matrix screen

  @TC-1662
  Scenario: Verify Filtered item list for Doc type dropdown
    Given User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User will click on the select Doc Type and see item list
      |filters|
      | 4 Way |
      |  DN   |

  @TC-1663
  Scenario: Validate case sensitivity for Doc type dropdown
    Given User is on approval matrix listing screen
    When User clicks on create approval matrix button
    Then User will be able to see Doc type for different case sensitive Doc type name
      |Doc Type |
      |4     |
      |4 W   |
      |d     |
      |D     |
      |Dn    |
      |4 wAy |
      |43rsf |
      |4 waygg |

    @TC-1664
    Scenario: Validate org type dropdown data when doc type- 4 way
      Given User is on approval matrix listing screen
      When User clicks on create approval matrix button
      Then User will see and able to fill organization filter,LEI filter,org type filter in all the fields
        |organisation name|LEI filter       |doc type filter|
        |CITIGROUP INC.   |CITIGROUP INC.   |4 Way          |
      And User will click on the Org type filter and able to see corresponding items for 4 Way Doc type

    @TC-1665
    Scenario: Validate org type dropdown data when doc type- DN
      Given User is on approval matrix listing screen
      When User clicks on create approval matrix button
      Then User will see and able to fill organization filter,LEI filter,org type filter in all the fields
        |organisation name|LEI filter       |doc type filter|
        |CITIGROUP INC.   |CITIGROUP INC.   |DN          |
      And User will click on the Org type filter and able to see corresponding items for DN Doc type

    @TC-1745
    Scenario: Create new Approval Matrix for Doc type DN
      Given User is on approval matrix listing screen
      When User clicks on create approval matrix button
      Then User can see and able to fill organization filter LEI filter org type filter doc type filter in all the fields
        |organisation name|LEI filter       |doc type filter|| org type filter |
        |CITIGROUP INC.   |CITIC Capital China Partners III, L.P.	   |DN     ||PB |
      And User will click on next button on the create approval matrix screen
      Then User will select document action and approval groups
        | Document Action    |
        | NEW DOCUMENT |
      And User will click on submit

    @TC-2355
    Scenario: Create new Approval Matrix for Doc type DN- Validate the message if group mapping already exists
      Given User is on approval matrix listing screen
      When User will search for the approval matrix
        |Approval matrix|
        | CITIGROUP INC. |
      And User will select the LEI, Doc type and Org type filter on approval matrix listing screen
        |Select LEI    |doc type filter|| org type filter |
        |CITIGROUP INC.|     DN	       ||PB	              |
      And Click on Update button
      Then User will select document action and approval groups
        | Document Action    |
        | EDIT APPROVAL WORKFLOW |
      And User should get the notification that group mapping already exist

    @TC-1746
    Scenario: Create new Approval Matrix for Doc type DN- Validate the message if approval matrix already exists
      Given User is on approval matrix listing screen
      When User clicks on create approval matrix button
      Then User can see and able to fill organization filter LEI filter org type filter doc type filter in all the fields for existing approval matrix
        |organisation name|LEI filter       |doc type filter|| org type filter |
        |CITIGROUP INC.   |CITIGROUP INC.	|DN             ||Client           |
      And User will click on next button
      Then User should get a notification that approval matrix already exists

    @TC-1747
    Scenario: Create new Approval Matrix for Doc type DN- remove group mapping
      Given User is on approval matrix listing screen
      When User will search for the approval matrix
        |Approval matrix|
        | CITIGROUP INC. |
      And User will select the LEI, Doc type and Org type filter on approval matrix listing screen
        |Select LEI    |doc type filter|| org type filter |
        |CITIC Capital China Partners III, L.P.|  DN  ||  Client  |
      And Click on Update button
      Then User will search for the Approval Group to be removed from Approval Matrix and remove it
        |Document Action|approval groups|
        |NEW DOCUMENT   | Test123Automation|
      And User will click on submit

