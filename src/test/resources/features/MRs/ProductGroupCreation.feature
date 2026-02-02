@document_type=DN @Global_MRs
@ProductGroup

Feature: Creating Product group for DMGS-7478

  Scenario:User creates a product group with data - for DMGS-7478
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on Create Product Group
    And User enters the Product group name
      | Product Group Name         |
      | Test_Automation_7478_1     |
    And Select the Organisation Name
      | Organisation Name     |
      | All Organisations     |
    Then Select asset class in Auth Products
      | Asset Class |
      | FX          |
    Then Select product family in Auth Products
      | Product Family |
      | Vanilla        |
    And Select product in Auth Product
      | Product           |
      | Vanilla Option    |
    Then Click on Add Product Line
    Then Select asset class in Auth Products
      | Asset Class |
      | FX          |
    Then Select product family in Auth Products
      | Product Family      |
      | Exotic Options      |
    And Select product in Auth Product
      | Product                    |
      | Single Barrier Digital    |
    Then Click on Add Product Line
    Then Clicks on ExpandAll button
    Then User selects the Settlement type
      |Non Deliverable|
    Then User selects the Touch direction
      | Touch Direction |
      | Up              |
    And Click on Submit





    And verifies the Product Group created notification pop up
    And verifies the Product Group
    Then User clicks on search for the product group to update
      | Product group             |
      | Test_Automation_TBD       |
    Then User clicks on PG delete button
    And verifies the Product Group deleted notification pop up
    Then User clicks on Create Product Group
    And User enters the Product group name
      | Product Group Name         |
      | Test_Automation_TBD        |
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
      | Product group             |
      | Test_Automation_TBD       |
    Then User clicks on PG delete button
    And verifies the Product Group deleted notification pop up