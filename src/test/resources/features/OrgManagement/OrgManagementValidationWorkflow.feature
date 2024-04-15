@document_type=4-way
@smoke @orgmanagement
Feature: Workflow of Organization Management Validation

  @TC-1354
  Scenario: Verify User can reach the Organisation screen
    Given User has logged in
    Then User navigates to the organisation screen

  @TC-1353
   Scenario: Verify the search functionality, where search by LEI ID
    Given User navigates to the organisation screen
    Then The search results should appear by typing 2 characters
      |search_lei|
      |BS|
    And The search should not be case sensitive
    |search_lei|
    |bSee|
    And The Org name can be alphanumeric
    |search_lei|
    |08PI3RG83G|

  @TC-1353
  Scenario: Verify the search functionality, where search by organisation name
    Given User navigates to the organisation screen
    Then The search results should appear by typing 2 characters
      |search_orgname|
      |st|
    And The search should not be case sensitive
      |search_orgname|
      |StOrM|
    And The Org name can be alphanumeric
      |search_orgname|
      |1355 STO|

  @TC-1355
  Scenario: Validation of elements present on the organization screen
    Given User is on the organization Screen
    Then User will be able to see predictive search bar and type for searching LEI id's
    |search lei|
    |JPMORGAN CHASE & CO.|
    And User will be able to see table consisting of columns LEI id, Name of organization, Address and action
    And User will be able to see update button
    And User will be able to see the pagination

  @TC-1355
    Scenario: Validation that when a LEI is searched, information is visible on the listing screen
    Given User is on the organization Screen
    When User will be able to see predictive search bar and type for searching LEI id's
    |search lei|
    |JPMORGAN CHASE & CO.|
#    User with permission to update the LEI Orgtype status
    Then User will be able to see the information regarding the LEI on the listing screen


  @TC-1357
    Scenario: Verify pagination
    Given User is on the organization Screen
    Then User can see showing page
    And User can see Records per page
    And User can see Current read count
    And when the user is on the first page then prev button should be disabled
    And when the user is on the last page then next button should be disabled