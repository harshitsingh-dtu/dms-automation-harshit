@DMS-15 @DMS-117 @DMS-652
@smoke
@document_type=4-way
Feature: Workflow for Creating New Product Group
  Scenario: User is able to create a new Product Group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And Enters the new Product group name
      | Product Group Name   |
      | TestDemoTemp_|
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
    And verifies the Product Group