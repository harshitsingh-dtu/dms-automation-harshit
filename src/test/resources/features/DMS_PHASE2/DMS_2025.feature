@smoke
@document_type=3-way
@half1
Feature: Validate user is able to view/edit the list of funds associated with any client in a document


  @TC-2240
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'Edit Approval Workflow' document action for Enforced Documents and DN document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |DN|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT APPROVAL WORKFLOW|
    And User is able to see all the tab Disabled except ApprovalWorkflow and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window


    @TC-2241
    Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'EDIT ENFORCEMENT RULES' document action for Enforced Documents and DN document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |DN|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT ENFORCEMENT RULES|
    And User is able to see all the tab Disabled except Enforcement Rules and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window


  @TC-2242
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'EDIT LEGAL TERMS' document action for Enforced Documents and DN document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |DN|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT LEGAL TERMS|
    And User is able to see all the tab Disabled except Legal Terms and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window


    @TC-2242
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'EDIT LIMIT' document action for Enforced Documents and DN document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |DN|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT LIMIT|
    And User is able to see all the tab Disabled except Limit Scope and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window


      @TC-2244
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'REMOVE PRODUCTS' document action for Enforced Documents and DN document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |DN|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |REMOVE PRODUCTS|
    And User is able to see all the tab Disabled except Auth Scope and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window

  @TC-2253
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'REMOVE CURRENCY' document action for Enforced Documents and DN document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |DN|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |REMOVE CURRENCY|
    And User is able to see all the tab Disabled except Auth Scope and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window



    @TC-2245
  Scenario:Verify that the 'Edit' button is visible in the Funds list for the 'EDIT DOCUMENTS' document action for Enforced Documents and DN document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |DN|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT DOCUMENTS|
    And User is able to see all the tab are Enabled
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is able to see Edit button on Fund side window


  @TC-2246
  Scenario:Verify View Funds button is visible for any document action for Enforced Documents and DN document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |DN|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type click on Submit button and Redirected to Edit Document Screen
    Then User will able to see View Fund Details button




  @TC-2247
  Scenario:Verify View Funds button is visible for any document action for Enforced Documents and 4 Way document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |4 Way|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type click on Submit button and Redirected to Edit Document Screen
    Then User will able to see View Fund Details button for both Client


    @TC-2248
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'Edit Approval Workflow' document action for Enforced Documents and 4 Way document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |4 Way|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT APPROVAL WORKFLOW|
    And User is able to see all the tab Disabled except ApprovalWorkflow and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window
    And User will Click on Cancel and Click on View Fund Detail button of Client two redirected to side window for fund
    Then User is not able to see Edit button on Fund side window


      @TC-2249
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'EDIT ENFORCEMENT RULES' document action for Enforced Documents and 4 Way document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |4 Way|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT ENFORCEMENT RULES|
    And User is able to see all the tab Disabled except Enforcement Rules and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window
    And User will Click on Cancel and Click on View Fund Detail button of Client two redirected to side window for fund
    Then User is not able to see Edit button on Fund side window


        @TC-2250
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'EDIT LEGAL TERMS' document action for Enforced Documents and 4 Way document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |4 Way|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT LEGAL TERMS|
    And User is able to see all the tab Disabled except Legal Terms and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window
    And User will Click on Cancel and Click on View Fund Detail button of Client two redirected to side window for fund
    Then User is not able to see Edit button on Fund side window


  @TC-2251
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'EDIT LIMIT' document action for Enforced Documents and 4 Way document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |4 way|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT LIMIT|
    And User is able to see all the tab Disabled except Limit Scope and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window
    And User will Click on Cancel and Click on View Fund Detail button of Client two redirected to side window for fund
    Then User is not able to see Edit button on Fund side window


  @TC-2252
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'REMOVE PRODUCTS' document action for Enforced Documents and 4 Way document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |4 Way|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |REMOVE PRODUCTS|
    And User is able to see all the tab Disabled except Auth Scope and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window
    And User will Click on Cancel and Click on View Fund Detail button of Client two redirected to side window for fund
    Then User is not able to see Edit button on Fund side window


    @TC-2253
  Scenario:Verify that the 'Edit' button is not visible in the Funds list for the 'REMOVE CURRENCY' document action for Enforced Documents and 4 Way document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |4 Way|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |REMOVE CURRENCY|
    And User is able to see all the tab Disabled except Auth Scope and Preview&Submit
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is not able to see Edit button on Fund side window
    And User will Click on Cancel and Click on View Fund Detail button of Client two redirected to side window for fund
    Then User is not able to see Edit button on Fund side window


  @TC-2255
  Scenario:Verify that the 'Edit' button is visible in the Funds list for the 'EDIT DOCUMENTS' document action for Enforced Documents and 4 Way document types
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And user will select Doctype for Document type filter
      |Doc type|
      |4 Way|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT DOCUMENTS|
    And User is able to see all the tab are Enabled
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User is able to see Edit button on Fund side window
    And User will Click on Cancel and Click on View Fund Detail button of Client two redirected to side window for fund
    Then User is able to see Edit button on Fund side window


  @TC-2256
  Scenario:Verify that the user is able to Edit Funds list for 'Edit Documents' document action for Enforced Documents
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type Click on submit Button and Redirected to Edit Document Screen
      |Action type|
      |EDIT DOCUMENTS|
    And User is able to see all the tab are Enabled
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User will click on Edit button able to successfully add and remove a Fund
      |Funds   |
      |AAAAAA Bank|
      |AAAAA Bank|
    And Click on save and Get success message for update fund and Side Window geting closed




  @TC-2257
  Scenario:Verify that the user is able to View Funds list for any document action for Enforced Documents
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    Then User will click on Edit Button and able to see Edit Popup
    And User will Select Acting As to Edit Enforced Document
    And User will Select Action type click on Submit button and Redirected to Edit Document Screen
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User will Able to see Added Fund list on Side Window of Fund

  @TC-2258
  Scenario:Verify that the user is able to Edit Funds list for 'Edit Documents' document action for Draft Documents
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Action|
    When user will select value for Document Status filter value
      |Document Status|
      |Draft|
    And user will select value for Document Action filter
      |Document Action|
      |NEW DOCUMENT|
    Then User will click on Edit Button and Redirected to Edit Document Screen
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User will click on Edit button able to successfully add and remove a Fund
      |Funds|
      |AapBank Bank|
      |AAAAAAAaa   |
    And Click on save and Get success message for update fund and Side Window geting closed


   @TC-2259
   Scenario:Verify that the user is able to View Funds list for any document action for Draft Documents
    Given User is on the User onboarding screen
    And User will search for the added user and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |OSTTRA_OPSUSER|
      |OSTTRA_PSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEIs Org type and Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on Document Page
    And User Click on Column Selection button
    And User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    When user will select value for Document Status filter value
      |Document Status|
      |Draft|
    Then User will click on Edit Button and Redirected to Edit Document Screen
    And User will Click on View Fund Detail button redirected to side window for fund
    Then User will Able to see Added Fund list on Side Window of Fund
