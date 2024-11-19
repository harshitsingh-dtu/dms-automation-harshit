@document_type=3-way
@smoke
@DMS-2517
@half2
Feature: DMS-2517 As a OSTTRA OPS & PS user I should be having only USP_VIEW_ALL permissions only

  @TC-2600 @TC-2602
  Scenario: As a OSTTRA OPS and PS user Verify if User is able to redirect to USP Rider Template Listing screen
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
       #   user should be related to osttra
      |User|
      |maheshshelke@bluepi.in|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
    And Remove roles
      |roles|
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |4W_ORG_USER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |maheshshelke@bluepi.in|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on USP rider template tab under Groups & Template tab
    And Verify user is on USP Rider Template listing screen
    And Verify Create new template button for USP should not visible
    And Verify update button should not visible for all USP template


    @TC-2603
     Scenario:As a OSTTRA OPS and PS user Enforced Documents Validate PB Client USP Rider Template combinations are visible to the User
      Given User is on document listing screen
      And User clicks on User management
      And User reaches the User Management screen
      When User will search for the User
       #   user should be related to osttra
        |User|
        |maheshshelke@bluepi.in|
      And User will reach on the Edit Details screen
      And user will assign role
        |roles|
        |OSTTRA_PSUSER|
        |OSTTRA_OPSUSER|
      And Remove roles
        |roles|
        |DN_ORG_USER|
        |DN_APPROVAL_MANAGER|
        |DN_DOCUMENT_APPROVER|
        |DN_ORG_VIEWONLY_USER|
        |4W_ORG_VIEWONLY_USER|
        |4W_DOCUMENT_APPROVER|
        |4W_APPROVAL_MANAGER|
        |4W_ORG_USER|
      And Assign at least one LEI with DN document type
      And Assign at least one LEI with four way document type
      And Click on Submit on role assigning screen
      And User will logout of the application
      When user types in the email id
        |email id|
        |maheshshelke@bluepi.in|
      And user types in the password and submit
        |password|
        |Dummy@1234|
      When Click on the column selection button
      And select filter and click on apply button verify filter is added on listing screen
        |filter|
        |Document Action|
      And select document action using document action filter
        |doc_action|
        |New Document|
        |Edit Documents|
      And user will select value for Document Status filter value
        |Document Status|
        |Enforced|
      And Click on on edit button
      And Select Acting As on popup
      And Select action type on popup
        |action_type|
        |Apply USP Rider|
      And click on the submit button on pop up screen
      And Verify elements for Apply USP Rider
      And Verify create new button should not visible if USP template is not available

  @TC-2610
  Scenario:As a OSTTRA OPS & PS AND Org_User user -Enforced Documents- Validate PB Client USP Rider Template combinations are visible to the User
    Given User is on document listing screen
    And User clicks on User management
    And User reaches the User Management screen
    When User will search for the User
       #   user should be related to osttra
      |User|
      |maheshshelke@bluepi.in|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
      |DN_ORG_USER|
      |4W_ORG_USER|
    And Remove roles
      |roles|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
    And Assign at least one LEI with DN document type
    And Assign at least one LEI with four way document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |maheshshelke@bluepi.in|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    When Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Action|
    And select document action using document action filter
      |doc_action|
      |New Document|
      |Edit Documents|
    And user will select value for Document Status filter value
      |Document Status|
      |Enforced|
    And Click on on edit button
    And Select Acting As on popup
    And Select action type on popup
      |action_type|
      |Apply USP Rider|
    And click on the submit button on pop up screen
    And Verify elements for Apply USP Rider
    And Verify create new button should visible on single edit USP rider screen
