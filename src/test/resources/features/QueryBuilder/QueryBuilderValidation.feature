@smoke
@querybuilder
@dmsphase1 @document_type=4-way
Feature: Validation for Query Builder
  @test
  Scenario: Verify that all the elements of query builder are visible
    Given User is on the all document screen
    Then User can see query builder
    And User can see Add Edit query button
    And User can see select query dropdown

  Scenario: Verify the Add/Edit query screen elements
    Given User is on the all document screen
    And User can see Add Edit query button
    When User will click on the Add Edit query button
    Then User will be redirected to Add Edit query screen
    And User can see select query dropdown on Add Edit screen
    And User can see and type into the query name
    And user can see Add query button
    And User can see the cancel button on Add Edit screen
    And User can see Save and Apply button on the Add Edit screen
    And  User can see Apply button on the Add Edit screen

  Scenario: Verify User is able to create a query and Apply
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the query name on Add Edit screen
      |query name|
      |auto_test___|
    And User clicks on Add query block
    And User selects the field operator and value
      |field|operator|value|
      |Document ID|= |4W-007510-A|
    Then User clicks on Apply

  Scenario: Verify User is able to create a query and save it
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the query name on Add Edit screen
      |query name|
      |auto_test1235554|
    And User clicks on Add query block
    And User selects the field operator and value
      |field|operator|value|
      |Document ID|= |4W-007510-A|
    Then User clicks on save and apply

  Scenario: Verify User is able to remove a query block
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User will select a existing query from Add Edit screen
      |query block|
      |auto_test123|
    And User will be able to remove a query block
      |field|
      |Document id|

  Scenario: Verify user is able to apply existing query
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User will select a existing query from select query dropdown on document screen
      |query block|
      |auto_test123|
    Then User clicks on Apply

  Scenario: Verify error when not given query name
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    And User clicks on Add query block
    And User selects the field operator and value
      |field|operator|value|
      |Document ID|= |4W-007510-A|
    Then User clicks on save and apply
    And User gets an error on the Add Edit screen

  Scenario: Verify error when query block fields are missing
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the query name on Add Edit screen
      |query name|
      |auto_test123|
    And User clicks on Add query block
    Then User clicks on save and apply
    And User gets an error on the Add Edit screen

  Scenario: Verify multiple query block
    Given User is on the all document screen
    And User will click on the Add Edit query button
    And User will be redirected to Add Edit query screen
    When User gives the query name on Add Edit screen
      |query name|
      |auto_test123|
    And User clicks on Add query block
    And User performs multiple Add query block
      |field|operator|value|condition|
      |Document ID|= |4W-241962-A |AND|
      |Document ID|= |4W-675352-A|null|
    Then User clicks on save and apply
