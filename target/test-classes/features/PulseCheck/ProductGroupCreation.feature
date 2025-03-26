@document_type=4-way @ProductGroup
@PulseCheck
Feature: Validate Product Group created Successfully notification @DMS_1750

Scenario: Product Group created Successfully message is getting displayed - this is creating data for PGExpandAll
  Given User is on the Dashboard page and navigate to Product Group
  When User clicks on Create Product Group
  And Enters the new Product group name
    | Product Group Name   |
    | TestAutomation0802|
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
  And Click on Submit
  And verifies the Product Group created notification pop up
  And verifies the Product Group

Scenario: Product Group created Successfully - this is creating data for AuthScopeExpandAll
  Given User is on the Dashboard page and navigate to Product Group
  When User clicks on Create Product Group
  And Enters the new Product group name
    | Product Group Name   |
    | TestAutomationAuth   |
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
    | Future    |
  Then Click on Add Product Line
  And Click on Submit
  And verifies the Product Group created notification pop up
  And verifies the Product Group
