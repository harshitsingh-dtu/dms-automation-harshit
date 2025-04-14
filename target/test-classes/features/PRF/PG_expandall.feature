@PRF @document_type=4-way
@ProductGroup @PG_ExpandAll
Feature: Expand All Functionality in Product Group - this script should run after DMS-1750

Scenario:User creates a template and validates Expand All button
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And Enters the new Product group name
    | Product Group Name   |
    | Test_Automation_PG   |
    And Select the Organisation Name
    | Organisation Name |
    | All               |
    Then Select asset class in Auth Products
    | Asset Class |
    | FX          |
    Then Select product family in Auth Products
    | Product Family |
    | Cash           |
    And Select product in Auth Product
    | Product |
    | Spot    |
    Then Click on Add Product Line
    Then Select asset class in Auth Products
    | Asset Class |
    | FX          |
    Then Select product family in Auth Products
    | Product Family |
    | Cash           |
    And Select product in Auth Product
    | Product |
    | Future|
    Then Click on Add Product Line
    And Clicks on ExpandAll button
    And User validates product lines are expanded
    And User validates CollapseAll button
    And Click on Submit
    And verifies the Product Group created notification pop up
    And verifies the Product Group

Scenario:User Validates if all rows are tried to be deleted then there should get warning message
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And Enters the new Product group name
        | Product Group Name        |
        | Test_Automation_Empty     |
    And Select the Organisation Name
        | Organisation Name |
        | All               |
    Then Select asset class in Auth Products
        | Asset Class |
        | FX          |
    Then Select product family in Auth Products
        | Product Family |
        | Cash           |
    And Select product in Auth Product
        | Product |
        | Spot    |
    Then Click on Add Product Line
    And User validates ExpandAll button
    And User clicks on Delete icon
    And User validates warning message

Scenario:User opens an existing PG and validates Expand/Collapse All button
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on search for the product group to update
        | Product group       |
        | Test_Automation_PG  |
    And Clicks on update button
    And Clicks on ExpandAll button
    And User validates product lines are expanded
    And User validates CollapseAll button

Scenario:User updates an existing PG and validates Expand/Collapse All button
Given User is on the Dashboard page and navigate to Product Group
When User clicks on search for the product group to update
    | Product group       |
    | TestAutomation0802  |
And Clicks on update button
Then Select asset class in Auth Products
    | Asset Class |
    | FX          |
Then Select product family in Auth Products
    | Product Family |
    | Cash           |
And Select product in Auth Product
    | Product |
    | Future    |
Then Click on Add Product Line
And Clicks on ExpandAll button
And User validates product lines are expanded
And User validates CollapseAll button
