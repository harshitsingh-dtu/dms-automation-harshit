@smoke
@dmsphase2
@document_type=3-way
Feature: Verify that user should be able to  create, edit or view  document template as per assigned roles (doctype level)

  @TC-1978
  Scenario: View button is visible to User if EDIT_OWN permissions are not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_VIEWONLY_USER|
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
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User will search to Document template that belongs to DN and 4 Way Able to see view button for correspondence searched template
      | TemplateName   |
      |TestDemoTemp888	|
      |Test Template	|

  @TC-1979
  Scenario: View button is visible for 4Way Document Template to User if 4WayEDIT_OWN permissions are not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for 4 way Doctype
      |Doc type|
      |4 Way   |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User will search to Document template that belongs to 4 Way Able to see view button for correspondence searched template
      | TemplateName   |
      |TestDemoTemp888|


  @TC-1980
  Scenario: View button is visible to User for DN Document Template if DN_EDIT_OWN permissions are not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |DN_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for DN Doctype
      |Doc type|
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User will search to Document template that belongs to DN Able to see view button for correspondence searched template
      | TemplateName   |
      |Test Template  |



  @TC-1983
  Scenario:  Edit button is visible to User if EDIT_OWN permissions are assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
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
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User will search to Document template that belongs to DN and 4 Way Able to see update button for correspondence searched template
      | TemplateName   |
      |TestDemoTemp888	|
      |Test Template	|


  @TC-1984
  Scenario:  Create Document Template button not visible to User if CREATE_OWN permissions are not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_VIEWONLY_USER|
      |DN_ORG_VIEWONLY_USER|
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
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User is not able to see Create new Template button

  @TC-1985
  Scenario:  Create Document Template button is visible to User if CREATE_OWN permissions are  assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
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
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User is able to see Create new Template button

    @TC-1986
  Scenario:  Validate the Organization dropdown data visible to User if CREATE_OWN permissions are assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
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
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User is able to see Create new Template button
    And User will click on create new template button and get redirected to create new document template screen
    And User will enter the document template name and click on the organization dropdown, then list of organizations assigned to user will be visible in the dropdown
      |Template Name|
      |Autotest     |

      @TC-1987
  Scenario:  Validate the Create new Template button When DN_CREATE_OWN permissions are not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |DN_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for DN Doctype
      |Doc type|
      |DN      |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User is not able to see Create new Template button

  @TC-1988
  Scenario:  Validate the Create new Template button When 4Way_CREATE_OWN permissions are not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_ORG_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for 4 way Doctype
      |Doc type|
      |4 Way   |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User is not able to see Create new Template button

  @TC-1989
  Scenario: Only 4Way Templates are visible to User if 4Way View_OWN permissions are assigned and DN_VIEW_OWN permissions are not assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |4W_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |DN_APPROVAL_MANAGER|
      |DN_ORG_USER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for 4 way Doctype
      |Doc type|
      |4 Way   |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User is able to see No result found when search for Document template that belongs to DN
      | TemplateName   |
      |Test Template |
    And User is able to see correspondence result when Search for Document template that belongs to 4 Way
      | TemplateName   |
      |TestDemoTemp888 |

    @TC-1990
  Scenario: Only DN Templates are visible to User if 4Way View_OWN permissions are not assigned and DN_VIEW_OWN permissions are assigned
    Given User is on the User onboarding screen
    And User will search for the added user, and able to see corresponding result
      |User Email|
      |mahesh.shelke@osttra.com|
    When User Click on Update button and redirect to update screen
    And User navigate to role mapping section and Assign role in case not assigned
      |Role |
      |DN_ORG_VIEWONLY_USER|
    And User navigate to role mapping section and remove role in case assigned
      |Role |
      |4W_ORG_VIEWONLY_USER|
      |4W_ORG_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
    And User Navigate to LEI's Org type & Doctype Mapping Section add atleast one one LEI for DN Doctype
      |Doc type|
      |DN   |
    And Click on Submit button, get success message and redirect to user management screen
    And click on profile icon and logout the current profile
    Then Re-Login with the Credentials of updated user
      |Email |Password|
      |mahesh.shelke@osttra.com|Dummy@1234|
    And User will go to Document template screen
    And User is able to see No result found when search for Document template that belongs to 4 way
      | TemplateName   |
      |TestDemoTemp888 |
    And User is able to see correspondence result when Search for Document template that belongs to DN
      | TemplateName   |
      |Test Template |

