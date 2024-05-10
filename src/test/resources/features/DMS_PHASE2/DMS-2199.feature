@smoke
@document_type=3-way
@half1
Feature: Verify User should be able to add an already existing USP Rider to a document


  @TC-2343
  Scenario: Validate User is able to redirect to USP Rider Tab for Draft Documents New and Edit Document action
    Given User is on the all document screen
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
      |Document Action|
    When user will select value for Document Status filter
      |Document Status|
      |Draft|
    And user will select value for Document Action filter
      |Document Action|
      |NEW DOCUMENT|
    Then User will click on Edit Button and redirect to Edit Screen then able to see USP Rider tab
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User Will Navigate Back to Listing Screen
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
      |Document Action|
    When user will select value for Document Status filter
      |Document Status|
      |Draft|
    And user will select value for Document Action filter
      |Document Action|
      |Edit DOCUMENTS|
    Then User will click on Edit Button and redirect to Edit Screen then able to see USP Rider tab
    And USer will Click on USP Rider tab and Redirected to USP Rider tab

  @TC-2344
  Scenario: Validate User is able to redirect to USP Rider Tab for Enforced Documents New and Edit Document action
    Given User is on the all document screen
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
      |Document Action|
    When user will select value for Document Status filter
      |Document Status|
      |Enforced|
    And user will select value for Document Action filter
      |Document Action|
      |NEW DOCUMENT|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |Edit Documents|
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User Will Navigate Back to Listing Screen
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
      |Document Action|
    When user will select value for Document Status filter
      |Document Status|
      |Enforced|
    And user will select value for Document Action filter
      |Document Action|
      |Edit DOCUMENTS|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |Edit Documents|
    And USer will Click on USP Rider tab and Redirected to USP Rider tab


  @TC-2345
#    roles required
  Scenario: Validate PB Client USP Rider Template combinations are visible to the User for New DN Document
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    And User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
    Then user is able to see Select parties section section with respective parties filters
    And User will select parties all required parties
      |PrimeBroker-1 |
      |Osttra |
    And user will click on next button and get Success message then redirected to edit document screen
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User is able to see all the Information on USP Rider Template
    And User is able to check USP Rider Document availability
    And User is able to see template combination according to Document type

  @TC-2346
#    Roles required
  Scenario: Validate PB Client USP Rider Template combinations are visible to the User for New 4 Way Document
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    And User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
    Then user is able to see Select parties section section with respective parties filters
    And User will select parties all required parties
      |PrimeBroker-1 |
      |Osttra |
    And user will click on next button and get Success message then redirected to edit document screen
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User is able to see all the Information on USP Rider Template
    And User is able to check USP Rider Document availability
    And User is able to see template combination according to Document type


    @TC-2342
  Scenario: Validate USP Rider Tab is visible to the User, While Creating Documents
    Given User is on Document Page
    When User will click on Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |4 Way   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
    Then user is able to see Select parties section section with respective parties filters
    And User will select parties all required parties
      |PrimeBroker-1 |
      |Osttra |
    And user will click on next button and get Success message then redirected to edit document screen
    Then User is able to see USP Rider tab Along with other tabs

  @TC-2347
#    Roles required
  Scenario: Validate PB Client USP Rider Template combinations are visible to the User for Draft Documents
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    And User is on the all document screen
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
      |Document Action|
    When user will select value for Document Status filter
      |Document Status|
      |Draft|
    And user will select value for Document Action filter
      |Document Action|
      |NEW DOCUMENT|
    Then User will click on Edit Button and redirect to Edit Screen then able to see USP Rider tab
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User is able to see all the Information on USP Rider Template
    And User is able to check USP Rider Document availability
    And User is able to see template combination according to Document type



  @TC-2348
#    Roles required
  Scenario: Validate PB Client USP Rider Template combinations are visible to the User for Enforced Documents
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    And User is on the all document screen
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
      |Document Action|
    When user will select value for Document Status filter
      |Document Status|
      |Enforced|
    And user will select value for Document Action filter
      |Document Action|
      |NEW DOCUMENT|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |Edit Documents|
    Then User is able to see USP Rider tab Along with other tabs
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User is able to see all the Information on USP Rider Template
    And User is able to check USP Rider Document availability
    And User is able to see template combination according to Document type


  @TC-2349
  Scenario: Validate When USP rider addedremoved in new document its visible in draft of the document
    Given User is on the all document screen
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
      |Document Action|
    When user will select value for Document Status filter
      |Document Status|
      |Draft|
    And user will select value for Document Action filter
      |Document Action|
      |NEW DOCUMENT|
    Then User will click on Edit Button and redirect to Edit Screen then able to see USP Rider tab
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User is able to see all the Information on USP Rider Template
    And User is able to addremove USP Rider and save as Draft Then redirect to same document and able to see changes for USP Rider

  @TC-2350
  Scenario: Validate For DraftEnforced Document when USP Rider Template combinations does not exist
    Given User is on the all document screen
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
      |Document Action|
    When user will select value for Document Status filter
      |Document Status|
      |Enforced|
    And user will select value for Document Action filter
      |Document Action|
      |NEW DOCUMENT|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type then Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |Edit Documents|
    Then User is able to see USP Rider tab Along with other tabs
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User is able to see all the Information on USP Rider Template
    And User is able to see Create New Button for USP Rider when PB is online and not able to see in case of PB lite
    Then User Will Navigate Back to Listing Screen
    When user will select value for Document Status filter
      |Document Status|
      |Draft|
    And user will select value for Document Action filter
      |Document Action|
      |NEW DOCUMENT|
    Then User will click on Edit Button and redirect to Edit Screen then able to see USP Rider tab
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User is able to see all the Information on USP Rider Template
    And User is able to see Create New Button for USP Rider when PB is online and not able to see in case of PB lite




  @TC-2351
  Scenario: Validate when Click on accordion button, details should be displayed corresponding to USP Rider template
    Given User is on the all document screen
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
      |Document Action|
    When user will select value for Document Status filter
      |Document Status|
      |Draft|
    And user will select value for Document Action filter
      |Document Action|
      |NEW DOCUMENT|
    Then User will click on Edit Button and redirect to Edit Screen then able to see USP Rider tab
    And USer will Click on USP Rider tab and Redirected to USP Rider tab
    Then User is able to see all the Information on USP Rider Template
    And User is able to see template combination according to Document type
    Then User will click on accordion button and able to see details of Available USP Rider



