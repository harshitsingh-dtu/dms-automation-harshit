@smoke
@dmsphase2
@document_type=3-way

Feature: Validate User should be able to add fund/s to a new document for every client


  @TC-2210
  Scenario: Verify Add Funds option is visible on Create New Document screen with DN Doc type
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and ExecutingBroker-1 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType


    @TC-2211
  Scenario: Verify Add Funds option is visible on Create New Document screen with 4 Way Doc type
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType


  @TC-2212
  Scenario: Verify User is able to click Add Funds button
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then should be able to see side window for Funds

  @TC-2213
  Scenario: Verify user is able to see all the Elements on Funds side window
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds



  @TC-2214
  Scenario: Verify User is able to Search using LEI ID on Funds side wiondow
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User is click on Search Box and Search for LEI then able to see Correspondence searched Result
      |LEI ID|
      |549300TVVMO4C1HNSG64|
      |9845008BSEED6B1A9984|

    @TC-2215
  Scenario: Verify User is able to Search using LEI NAME on Funds side window
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User is click on Search Box and Search for LEI then able to see Correspondence searched Result
      |LEI Name|
      |ANAND BHAWAN|
      |ATLANTIC EQUITIES LLP|

  @TC-2216
  Scenario: Verify User is able to select multiple Funds in Search box
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box and able to randomally select multiple LEIs


    @TC-2217
  Scenario: Verify User is able to see Funds list in Search box
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box then able to see Funds List in search box

  @TC-2218
  Scenario: Verify No Record Found is displayed when no Funds are added
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box and able to randomally select multiple LEIs
    And User is able to see No Record Found Text in case no funds are added


    @TC-2219
  Scenario: Verify user is able to see Add button visible while adding new Funds in Search box
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User is click on Search Box and Search for LEI that doesn't exist in the System then able to see Add button Along with Correspondence searched Result
      |LEI ID OR LEI Name|
      |Axis Bank|
      |HDFC Bank|

  @TC-2220
  Scenario: Verify User is able to see added Funds list in Side Window
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section

#   LEI ID OR LEI Name Should be same for both Step
  @TC-2221
  Scenario: Verify User is able to add Funds
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User clicks on the search box, enters a non-existent LEIs, clicks 'Add' button, and views the selected LEIs in the 'Added Funds List' section
      |LEI ID OR LEI Name|
      |Indian Bank|
    And User will click on save button and again navigate to Add fund Screen
    And User will able to see recently added LEIs in the Added Funds list section
      |LEI ID OR LEI Name|
      |Indian Bank|

  @TC-2222
  Scenario: Verify User is able to Remove Funds
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section
    And User clicks on the search box, enters a non-existent LEIs, clicks 'Add' button, and views the selected LEIs in the 'Added Funds List' section
      |Funds|
      |Indian Bank|
      |SBI Bank   |
      |RBI Bank   |
    And User will click on save button and again navigate to Add fund Screen
    And User will able to remove funds Successfully
      |Funds|
      |SBI Bank|
      |Indian Bank|

  @TC-2223
  Scenario: Verify Add/Remove Funds of one client shouldn't affect the funds for other client
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section
    And User will click on Add Funds Button for Client2 then able to see all the elements on side window for Funds
    And User will click on Search Box and select some LEIs for Add fund of Client2 then able to see Selected Funds in the Added Funds list section
    Then User will able to see AddRemove Funds of one client shouldnt affect the funds for other client
      |One More Added Fund |
      |IDFC Bank           |



  @TC-2224
  Scenario: Verify changing doc type should Reset Funds
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section
    And User clicks on the search box, enters a non-existent LEIs, clicks 'Add' button, and views the selected LEIs in the 'Added Funds List' section
      |LEI ID OR LEI Name|
      |Indian Bank|
    And User will Click on save button, and Change Doc type
      |Doc Type |Acting AS |
      |4 Way   |PB   |
    And User Again Navigate to Add FundScreen then All added funds Should be reset



  @TC-2225
  Scenario: Verify changing Acting As should NOT Reset Funds
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
#    Then User is able to see Select parties section with PrimeBroker-1 and PrimeBroker-2 and Client-2 and Client-1 filters with +Add Fund Button
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section
    And User clicks on the search box, enters a non-existent LEIs, clicks 'Add' button, and views the selected LEIs in the 'Added Funds List' section
      |LEI ID OR LEI Name|
      |Indian Bank|
    And User will click on the save button, then change the 'Acting As', and then be redirected to the Add Fund screen where they will be able to see the added funds
      |Acting AS |
      |EB   |

  @TC-2227
  Scenario: Verify Request to create DN , User is able to add Funds
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |DN_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Select input for Acting As
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box then able to see Funds List in search box
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section
    And User clicks on the search box, enters a non-existent LEIs, clicks 'Add' button, and views the selected LEIs in the 'Added Funds List' section
      |LEI ID OR LEI Name|
      |Indian Bank|
      |RBI Bank   |
    Then User will click on the save button, then click on the add fund button again, and be redirected to the add funds side screen, where they will be able to see previously added funds


  @TC-2226
  Scenario: Verify Request to create DN -User is able to submit request after adding Funds
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |DN_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Select input for Acting As
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box then able to see Funds List in search box
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section
    And User clicks on the search box, enters a non-existent LEIs, clicks 'Add' button, and views the selected LEIs in the 'Added Funds List' section
      |LEI ID OR LEI Name|
      |Indian Bank|
      |RBI Bank   |
    Then User will click on the save button, then click on the add fund button again, and be redirected to the add funds side screen, where they will be able to see previously added funds
    And User will CLick on save Button on Fund Side window and Redirected to Request to create new document Screen
    And User will select parties all required parties according to Doc type
    And User will Click on Submit Request button and navigate to see Define Reviewer POPUP
    And User will Select Reviewer and Click on Submit Button and Get Success POPUP With Gotit Button


  @TC-2228
  Scenario: Verify Request to create 4 Way , User is able to add Funds
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Select input for Acting As
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box then able to see Funds List in search box
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section
    And User clicks on the search box, enters a non-existent LEIs, clicks 'Add' button, and views the selected LEIs in the 'Added Funds List' section
      |LEI ID OR LEI Name|
      |Axis Bank|
      |HDFC Bank   |
    Then User will click on the save button, then click on the add fund button again, and be redirected to the add funds side screen, where they will be able to see previously added funds


  @TC-2229
  Scenario: Verify Request to create 4 Way -User is able to submit request after adding Funds
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_USER|
      |4W_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Select input for Acting As
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box then able to see Funds List in search box
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section
    And User clicks on the search box, enters a non-existent LEIs, clicks 'Add' button, and views the selected LEIs in the 'Added Funds List' section
      |LEI ID OR LEI Name|
      |SBI Bank|
      |City Bank   |
    Then User will click on the save button, then click on the add fund button again, and be redirected to the add funds side screen, where they will be able to see previously added funds
    And User will CLick on save Button on Fund Side window and Redirected to Request to create new document Screen
    And User will select parties all required parties according to Doc type
    And User will Click on Submit Request button and navigate to see Define Reviewer POPUP
    And User will Select Reviewer and Click on Submit Button and Get Success POPUP With Gotit Button


  @TC-2230
  Scenario: Verify Request to create , User is able to add Funds
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    When User will click on Request to Create new document button and redirected to Request to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Select input for Acting As
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box then able to see Funds List in search box
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section
    And User clicks on the search box, enters a non-existent LEIs, clicks 'Add' button, and views the selected LEIs in the 'Added Funds List' section
      |LEI ID OR LEI Name|
      |Axis Bank|
      |RII Bank   |
    Then User will click on the save button, then click on the add fund button again, and be redirected to the add funds side screen, where they will be able to see previously added funds


  @TC-2231
  Scenario: Verify Request to create -User is able to submit request after adding Funds
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    When User will click on Request to Create new document button and redirected to Request to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Select input for Acting As
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will click on Search Box then able to see Funds List in search box
    And User will click on Search Box and select some LEIs then able to see Selected Funds in the Added Funds list section
    And User clicks on the search box, enters a non-existent LEIs, clicks 'Add' button, and views the selected LEIs in the 'Added Funds List' section
      |LEI ID OR LEI Name|
      |IDFC Bank|
      |City Bank   |
    Then User will click on the save button, then click on the add fund button again, and be redirected to the add funds side screen, where they will be able to see previously added funds
    And User will CLick on save Button on Fund Side window and Redirected to Request to create new document Screen
    And User will select parties all required parties according to Doc type
    And User will Click on Submit Request button and navigate to see Define Reviewer POPUP
    And User will Select Reviewer and Click on Submit Button and Get Success POPUP With Gotit Button


  @TC-2236
  Scenario: Verify User is able to Search using LEI ID in Added Funds List
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will select some LEIs to add funds then search one of the Selected fund through LEI ID in Added List and able to get search result

  @TC-2237
  Scenario: Verify User is able to Search using LEI Name in Added Funds List
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
    Then User is able to see Selected Parties and filters according to DocType
    And User will click on Add Funds Button then able to see all the elements on side window for Funds
    And User will select some LEIs to add funds then search one of the Selected fund through LEI NAME in Added List and able to get search result

