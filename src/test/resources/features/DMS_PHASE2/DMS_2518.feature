@document_type=3-way
@smoke
@half2
Feature: Verify user should be available with a apply USP Action to define the relative approval cycle of documents

  @TC-2620
  Scenario: Validate User is able to see USP Rider option for Approval Matrix
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    When User is on approval matrix listing screen
    And User clicks on create approval matrix button
    Then User should be able to see all information on the create new approval matrix screen
    And User can see and able to fill organization filter LEI filter org type filter doc type filter in all the fields
    And User will Click on next button and redirected to Update Approval Matrix Screen
    Then User will able to see Apply USP Rider under Document Action
    And User will Redirected to Approval matrix listing screen
    Then User will Click on Update button and Redirected to Update Approval Matrix Screen
    Then User will able to see Apply USP Rider under Document Action

  @TC-2621
  Scenario: Validate User is able to see USP Rider option for Document template
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    And User will go to Document template screen
    When User will click on create new template button and get redirected to create new document template screen
    And User will able to see and fill template name organisation name and Doctype
      |Template Name|
      |Auto test    |
    And user will click on next button and redirected Update screen of Template screen
    Then User will able to see Apply USP Rider under Document Action
    And User will be redirected to document template screen
    Then User will Click on Update button and Redirected to Update Document template screen
    Then User will able to see Apply USP Rider under Document Action

    @TC-2622
  Scenario: Validate User is able to see USP Rider option for Create New Document
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    And User is on Document Page
    When User will click on Create new document button and redirected to Create new document screen
    And User will Select input for Document type
    And User will Select input for Acting As
    Then User is able to see Selected Parties and filters according to DocType
    And User will select parties all required parties
      |PrimeBroker-1 |
      |Osttra |
    And user will click on next button and get Success message then redirected to edit document screen
    Then User will able to see Apply USP Rider under Document Action


   @TC-2623
  Scenario: Validate User is able to see USP Rider option for Edit Document
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    And User is on Document Page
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
    And User will Select Action type then Click on submit Button and Redirected to approval workflow tab on Edit Document Screen
      |Action type|
      |Edit Documents|
    Then User will able to see Apply USP Rider under Document Action
    And User Will Navigate Back to Listing Screen
    When user will select value for Document Status filter
      |Document Status|
      |Draft|
    And user will select value for Document Action filter
      |Document Action|
      |NEW DOCUMENT|
    And User will click on Edit Button and redirect to approval workflow tab on Edit Document Screen
    Then User will able to see Apply USP Rider under Document Action

  @TC-2624
  Scenario: Validate Apply USP Rider option is visible for Edit Document
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
    When user will select value for Document Status filter
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Click on Action type dropdown and able to see Apply USP Rider in the dropdown list
      |Action type|
      |Apply USP Rider  |

  @TC-2625
  Scenario: Validate able to redirect to Edit screen for Apply USP Rider action
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
    When user will select value for Document Status filter
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Click on Action type dropdown and able to see Apply USP Rider in the dropdown list
      |Action type|
      |Apply USP Rider  |
    And User will select Action type as Apply USP Rider
      |Action type|
      |Apply USP Rider  |
    Then User will click on Submit Button and Redirected to USP Rider Tab on Edit Document Screen
    And  User is able to see all the buttons and all the tab Disabled except USP Rider and Preview&Submit

    @TC-2626 @TC-2628 @TC-2629
    Scenario: Validate User is able to Submit for approval perform Edit action Apply USP Rider
      Given User will be on Profile details of user
      Then Check User should have Osttra Admin role perform operation for USP Rider
      And User is on Document Page
      And User Click on Column Selection button
      And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
        |Column Name|
        |Document Status|
      When user will select value for Document Status filter
        |Document Status|
        |Enforced|
      Then User will click on Edit Button and able to see Edit Popup
      And User will Select Acting As to Edit Enforced Document
      And User will Click on Action type dropdown and able to see Apply USP Rider in the dropdown list
        |Action type|
        |Apply USP Rider  |
      And User will select Action type as Apply USP Rider
        |Action type|
        |Apply USP Rider  |
      Then User will click on Submit Button and Redirected to USP Rider Tab on Edit Document Screen
      And  User is able to see all the buttons and all the tab Disabled except USP Rider and Preview&Submit
      Then User will perform changes for USP Rider Tab and Submit for approval and able to see approved document on listing screen

  @TC-2627
  Scenario: Validate User is able to Save as Draft when perform Edit action Apply USP Rider
    Given User will be on Profile details of user
    Then Check User should have Osttra Admin role perform operation for USP Rider
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Status|
    When user will select value for Document Status filter
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Click on Action type dropdown and able to see Apply USP Rider in the dropdown list
      |Action type|
      |Apply USP Rider  |
    And User will select Action type as Apply USP Rider
      |Action type|
      |Apply USP Rider  |
    Then User will click on Submit Button and Redirected to USP Rider Tab on Edit Document Screen
    And  User is able to see all the buttons and all the tab Disabled except USP Rider and Preview&Submit
    Then User is able to addremove USP Rider and save as Draft Then redirect to same document and able to see changes for USP Rider


