@smoke
@dmsphase2

Feature: User should be able to open the details of any request directly from the listing screen

#  Data Should be Present for Used User and need to set data for regect and approve cases
  @TC-2061
  Scenario: Validate User able to redirect to Details of Access Request screen with the required roles and Permissions
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER |
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on the Approval Access Request screen
    When user will search for Request ID and able to get respective Result
    |Request ID |
    |N4W-378358|
    Then User will Click on View Details Button and should be Redirected to Approval Access Request Screen
    And User will Navigate to Document Access Request screen
    When user will search for Request ID and able to get respective Result
      |Request ID |
      |N4W-378358 |
    Then User will Click on View Details Button and should be Redirected to Documents Access Request Screen

  @TC-2062
  Scenario: Validate all the elements on Details of Access request screen with the required roles and Permissions
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER |
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on the Approval Access Request screen
    And user will search for Request ID and able to get respective Result
      |Request ID |
      |N4W-378358|
    And Click on respective button redirected to another screen
    And User is able to see all the Information
    Then user Will check the information According to Status

  @TC-2080
  Scenario: Validate Approve/Reject button is visible on Approval Access Request screen with the required roles and Permissions
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER |
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on the Approval Access Request screen
    And User will Enter Status and able to see ApproveReject button under Action Column
    |Status|
    |Pending|

    @TC-2060
  Scenario: Validate View Details button is visible on Approval Access Request screen with the required roles and Permissions
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER |
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on the Approval Access Request screen
    And User will Enter Status and able to see View button under Action Column
      |Status|
      |Approved|
      |Rejected|

#need to confirm roles
  @TC-2187
  Scenario: Validate View Details button is visible on Document Access Request screen with the required roles and Permissions
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER |
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User will Navigate to Document Access Request screen
    And User will Enter Status and able to see View button under Action Column
      |Status|
      |Approved|
      |Rejected|

    @TC-2188
    Scenario: Validate the elements for Details of Access request screen on Document Access Request screen with the required roles and Permissions
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER |
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User will Navigate to Document Access Request screen
    And user will search for Request ID and able to get respective Result
      |Request ID |
      |NDN-644717|
    And Click on view Button and redirected to Details of access request screen
    Then User is able to see all the Information on access request screen


  @TC-2191 @TC-2232 @TC-2233
  Scenario: Validate User is able to Approve request on Details of approval access request screen with the required roles and Permissions
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER |
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on the Approval Access Request screen
    And user will search for Request ID and able to get respective Result
      |Request ID |
      |NDN-655523|
    And User will Click on ApproveReject button and redirected to Details of approval request screen
    Then User will click on approve button and get success message then redirected to Approval Access request Screen

    @TC-2192
  Scenario: Validate Request status changed from Pending to Approved on approval access request screen with the required roles and Permissions
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER |
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on the Approval Access Request screen
    And user will search for Request ID and able to get respective Result
      |Request ID |
      |NDN-644717|
    And User will Click on ApproveReject button and redirected to Details of approval request screen
    Then User will click on approve button and get success message then redirected to Approval Access request Screen
    And User will search for the Request ID that has just been approved and able to see status as Approved
      |Request ID |
      |NDN-644717|

  @TC-2193  @TC-2234  @TC-2235
  Scenario: Validate User is able to Reject request on Details of approval access request screen with the required roles and Permissions
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER |
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on the Approval Access Request screen
    And user will search for Request ID and able to get respective Result
      |Request ID |
      |NDN-335002|
    And User will Click on ApproveReject button and redirected to Details of approval request screen
    Then User will click on Reject button and get success message then redirected to Approval Access request Screen

  @TC-2194
  Scenario: Validate Request status changed from Pending to Rejected on approval access request screen with the required roles and Permissions
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |surbhi.gupta@bluepi.in|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_USER|
      |DN_ORG_USER|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER |
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |surbhi.gupta@bluepi.in|Dummy@123456|
    And User is on the Approval Access Request screen
    And user will search for Request ID and able to get respective Result
      |Request ID |
      |NDN-810955|
    And User will Click on ApproveReject button and redirected to Details of approval request screen
    Then User will click on Reject button and get success message then redirected to Approval Access request Screen
    And User will search for the Request ID that has just been Rejected and able to see status as Rejected
      |Request ID |
      |NDN-810955|



  @TC-2354
  Scenario: Validate Pagination for Document Access screen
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
    And User will click on Record Per page Dropdown and able to see Perpage count option
