@ApprovalGroupAndApprovalMatrix @Regression
@approvalMatrixWorkflow @ApprovalMatrix

Feature: Validation workflows for Approval matrix listing page


  @TC_ID=1398 @TC-6694
  Scenario: verify columns, search and pagination on approval matrix page
    Given user is on approval matrix listing screen
    Then user will be able to see create approval matrix button
    And user will be able to see search bar
    And user will be able to see organization name, LEIs name, org type, doc type, created on, action
    And user will be able to see update button
    Then User can see showing page
    And User can see Records per page
    And User can see Total record count
    And when the user is on the first page then prev button should be disabled
    And when the user is on the last page then next button should be disabled
    And user searches for a approval matrix and validates the results
      |approval matrix                          |LEI name  |org type filter|doc type filter|
      |OSTTRA INDIA SERVICES PRIVATE LIMITED    |OSTTRA INDIA SERVICES PRIVATE LIMITED     |PB             |DN          |

#    Bug in the App this will be fixed, hence failure is expected
  @TC-1662
  Scenario: Verify Filtered item list for Doc type dropdown
    Given User is on the create approval matrix screen
    And User validates the doc type dropdown values

  @TC-1898
  Scenario: Validate Org type filter on Approval Matrix Listing screen
    Given user is on approval matrix listing screen
    Then User validates the select org type dropdown values
    Then User will select the Org type on Approval Listing screen
      |Org Type|
      |PB  |
    Then User waits for 3 seconds
    And User validates all the Approval Matrix for the Org type searched

#Validation isn't working properly. This should have failed
  @TC-1664
  Scenario: Validate org type dropdown data when doc type- 4 way
    Given user is on approval matrix listing screen
    Then user searches for a approval matrix and validates the results
      |approval matrix |LEI name  |org type filter|doc type filter|
      |OSTTRA INDIA SERVICES PRIVATE LIMITED           |OSTTRA INDIA SERVICES PRIVATE LIMITED     |PB             |4 Way          |
    Then User validates the select org type dropdown values

  @TC-1665
  Scenario: Validate org type dropdown data when doc type- DN
    Given User is on the create approval matrix screen
    Then user validates and fills the organization filter,LEI filter,org type filter,doc type filter on create approval matrix screen
      | organisation name                       | LEI filter   | org type filter | doc type filter |
      |OSTTRA INDIA SERVICES PRIVATE LIMITED    |OSTTRA INDIA SERVICES PRIVATE LIMITED        |PB         |DN         |
    Then User validates the select org type dropdown values for DN
