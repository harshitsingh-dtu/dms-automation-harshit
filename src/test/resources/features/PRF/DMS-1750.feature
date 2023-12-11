@PRF
@DMS_1750
Feature: Bug- Validate Product Group created Successfully notification.

Scenario: Product Group created Successfully message is displayed when new product group is created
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
