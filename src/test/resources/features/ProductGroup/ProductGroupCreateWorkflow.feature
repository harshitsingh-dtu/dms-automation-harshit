@DMS-15 @DMS-117 @DMS-652
Feature: Workflow for Creating New Product Group

  @smoke
  Scenario Outline: User is able to create a new Product Group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And Enters the new <Product group name>
    And Select the <Organisation Name>
    Then Select <Asset Class> asset class in Auth Products
    Then Select <Product Family> product family in Auth Products
    And Select <Product> in Auth Product
    Then Click on Add Product Line
    And Click on Submit
    And verifies the Product Group
    Examples:
      | Product group name |  | Organisation Name |  | Asset Class |  | Product Family |  | Product |
      | DemoGroup          |  | All               |  | FX          |  | Cash           |  | Spot    |