@Regression @Document @DMGS-10292 
Feature: DMGS-10292 - Validate Total Record Count for Non-Admin User After Applying Query Filter

  Background:
    Given User is on the all document screen
    And User clicks on User management
    Then User reaches the User Management screen
    When User will search for the User
      | User                         |
      | automation.user3@yopmail.com |
    Then User clicks on update button
    Then User is able to see role mapping dropdown
    Then User is able to remove all the role
    And User is able to assign a role
      | role mapping     |
      | DN Org View Only |
    And User removes all existing LEI Org type mappings
    And User is able to select Doc type from Doc type dropdown
      | Doc Type |
      | DN       |
    And User is able to select LEI from LEIs dropdown
      | LEI                                   |
      | OSTTRA INDIA SERVICES PRIVATE LIMITED |
    And User is able to select Org type from Org type dropdown
      | Org type |
      | PB       |
    And User is able to add the LEI Org type combination
    And user will submit the changes

  @TC-DMGS-10292 @BugVerification @RecordCount
  Scenario: Total record count should be equal to or less than before query count for non-admin user
    When A "NonAdminOsttraPB" user logs into the application in an incognito window
    And The secondary user navigates to the document listing screen
    Then User captures the baseline total record count on the document dashboard
    When User will click on the Add Edit query button
    Then User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User selects the field operator and value
      | field           | operator | value    |
      | Document Status | =        | Enforced |
    Then User clicks on Apply
    Then User observes that the total record count is less than or equal to the before query count
    And Close the secondary browser