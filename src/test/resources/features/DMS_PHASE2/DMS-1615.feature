@smoke
@dmsphase2
@document_type=3-way
Feature: DMS-1615 As a user, I should be able to perform bulk edit as per doctype
#  for that Script user just need to change User EMail if user want to perform execution on different user
#   NOTE : Re-Login User Email and Password Should be correct and User Email Should be same for Step "Search user" or "ReLogin" user
  @TC-1991
  Scenario: Check Approve button not visible if APPROVE/REJECT permissions not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User is on the all document screen
    And User Click on Bulk Action Button
    And User is not able to see Approve Button


  @TC-1992
  Scenario: Check Reject button not visible if APPROVE/REJECT permissions not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User is on the all document screen
    And User Click on Bulk Action Button
    And User is not able to see Reject Button


  @TC-1993
  Scenario: Check Approve/Reject button visible if APPROVE/REJECT permissions are assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User is on the all document screen
    And User Click on Bulk Action Button
    And User is able to see Approve and Reject Button


  @TC-1994
  Scenario: Check Terminate button not visible if TERMINATE permissions not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User is on the all document screen
    And User Click on Bulk Action Button
    And User is not able to see Terminate Button


  @TC-1995
  Scenario: Check Terminate button not visible if TERMINATE permissions not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_DOCUMENT_APPROVER|
      |DN_DOCUMENT_APPROVER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User is on the all document screen
    And User Click on Bulk Action Button
    And User is not able to see Edit Button

  @TC-1996
  Scenario: Check Terminate/Edit button visible if TERMINATE permissions are assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_USER|
      |4W_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User is on the all document screen
    And User Click on Bulk Action Button
    And User is able to see Terminate and Edit Button

  @TC-2035
  Scenario: Validate the 4 Way not visible in the dropdown, when only DN permissions are assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_VIEWONLY_USER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |4W_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User is on the all document screen
    And User Click on Bulk Action Button
    And User will Click on any Bulk Action like Approve, Reject and able to Document action Popup
    And User will click on the document type dropdown and should only see 'DN' inside the dropdown

  @TC-2036
  Scenario: Validate DN not visible, when only 4Way permissions are assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_ORG_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
      |DN_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User is on the all document screen
    And User Click on Bulk Action Button
    And User will Click on any Bulk Action like Approve, Reject and able to Document action Popup
    And User will click on the document type dropdown and should only see '4 Way' inside the dropdown

  @TC-1997
  Scenario: Validate the Error for 4 Way, when only DN permissions are assigned and 4Way VIEW assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User is on the all document screen
    And User Click on Bulk Action Button
    And User will Click on any Bulk Action like Approve, Reject and able to Document action Popup
    And User is able to see permission error message when select '4 Way' doctype from Doc type Dropdown
    |Doc type|
    |4 Way   |

  @TC-1998
  Scenario: Validate the Error for DN, when only 4Way permissions are assigned and DN VIEW assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_VIEWONLY_USER|
      |DN_ORG_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_ORG_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |DN_DOCUMENT_APPROVER|
      |DN_APPROVAL_MANAGER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for both Doctype
      |Doc type|
      |4 Way   |
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User is on the all document screen
    And User Click on Bulk Action Button
    And User will Click on any Bulk Action like Approve, Reject and able to Document action Popup
    And User is able to see permission error message when select 'DN' doctype from Doc type Dropdown
      |Doc type|
      |DN   |