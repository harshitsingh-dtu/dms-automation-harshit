@productgroup @ProductGroupCreateWorkflow
@Regression

Feature: Workflow for Creating New Product Group

  @TC-2697 @TC-2698 @Sanity @TC-6662
  Scenario:User creates a product group with data, delete it and recreates the same
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And User enters the Product group name
      | Product Group Name  |
      | Test_Automation_TBD |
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
    Then User clicks on search for the product group to update
      | Product group       |
      | Test_Automation_TBD |
    Then User clicks on PG delete button
    And verifies the Product Group deleted notification pop up
    Then User clicks on Create Product Group
    And User enters the Product group name
      | Product Group Name  |
      | Test_Automation_TBD |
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
    Then User clicks on search for the product group to update
      | Product group       |
      | Test_Automation_TBD |
    Then User clicks on PG delete button
    And verifies the Product Group deleted notification pop up


  @TC-2699 @TC-2700
  Scenario:User creates an empty product group, delete it and recreates the same
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And User enters the Product group name
      | Product Group Name        |
      | Test_Automation_Empty_TBD |
    And Select the Organisation Name
      | Organisation Name |
      | All               |
    And Click on Submit
    And verifies the Authline Mandatory notification pop up
#    And verifies the Product Group
#    Then User clicks on search for the product group to update
#      | Product group             |
#      | Test_Automation_Empty_TBD |
#    Then User clicks on PG delete button
#    And verifies the Product Group deleted notification pop up
#    Then User clicks on Create Product Group
#    And User enters the Product group name
#      | Product Group Name         |
#      | Test_Automation_Empty_TBD  |
#    And Select the Organisation Name
#      | Organisation Name |
#      | All               |
#    And Click on Submit
#    And verifies the Product Group created notification pop up
#    And verifies the Product Group

  @TC-2701 @ignore @notapplicable
  Scenario:User selects an existing empty product group, delete it and validates the same
    Given User is on the Dashboard page and navigate to Product Group
    Then User clicks on search for the product group to update
      | Product group             |
      | Test_Automation_Empty_TBD |
    Then User clicks on PG delete button
    And verifies the Product Group deleted notification pop up
    And User clicks on search for the product group to update
      | Product group             |
      | Test_Automation_Empty_TBD |
    And User validates no record found

  @TC-2702 @TC-2712 @TC=6255 @TC=6261
  Scenario:User creates a empty product group with data, delete it and recreates the same
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And User enters the Product group name
      | Product Group Name        |
      | Test_Automation_Empty_TBD |
    And Select the Organisation Name
      | Organisation Name |
      | Osttra            |
    Then Select asset class in Auth Products
      | Asset Class |
      | FX          |
    Then Select product family in Auth Products
      | Product Family |
      | Bullion        |
    And Select product in Auth Product
      | Product                 |
      | Bullion Spot or Forward |
    Then Click on Add Product Line
    Then Select asset class in Auth Products
      | Asset Class |
      | FX          |
    Then Select product family in Auth Products
      | Product Family |
      | Volatility     |
    And Select product in Auth Product
      | Product         |
      | Volatility Swap |
    Then Click on Add Product Line
    And Click on Submit
    And verifies the Product Group created notification pop up
    And verifies the Product Group
    Then User clicks on search for the product group to update
      | Product group             |
      | Test_Automation_Empty_TBD |
    Then User clicks on PG delete button
    And verifies the Product Group deleted notification pop up
    Then User clicks on Create Product Group
    And User enters the Product group name
      | Product Group Name        |
      | Test_Automation_Empty_TBD |
    And Select the Organisation Name
      | Organisation Name |
      | Osttra            |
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
    Then User clicks on search for the product group to update
      | Product group             |
      | Test_Automation_Empty_TBD |
    Then User clicks on PG delete button
    And verifies the Product Group deleted notification pop up

  @TC-6681
  Scenario: To Validate duplicate product line in product group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And User enters the Product group name
      | Product Group Name   |
      | Test_Automation_PG01 |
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
      | Future  |
    Then Click on Add Product Line
    Then Select asset class in Auth Products
      | Asset Class |
      | FX          |
    Then Select product family in Auth Products
      | Product Family |
      | Cash           |
    Then Click on Add Product Line
    Then User clicks on edit icon on product line
    Then User select product from pop up
      | Future |
    Then click on the submit button on product group popup
    Then User click on submit button
    Then User validates the Document approved message
      | Duplicate Product Line. |
    Then User clicks on Cancel button

  @TC-6710
  Scenario: To Validate updating a product group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And User enters the Product group name
      | Product Group Name   |
      | Test_Automation_PG02 |
    And Select the Organisation Name
      | Organisation Name |
      | 07 GALOIS         |
    Then Select asset class in Auth Products
      | Asset Class |
      | FX          |
    Then Select product family in Auth Products
      | Product Family |
      | Cash           |
    And Select product in Auth Product
      | Product |
      | Future  |
    Then Click on Add Product Line
    Then Clicks on Submit Button
    Then User clicks on search for the product group to update
      | Product group        |
      | Test_Automation_PG02 |
    Then User Click on Update button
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
    Then Clicks on Submit Button
    Then User validates the message
      | Product Group updated successfully |
    Then User clicks on search for the product group to update
      | Product group        |
      | Test_Automation_PG02 |
    Then User clicks on PG delete button
    And verifies the Product Group deleted notification pop up

