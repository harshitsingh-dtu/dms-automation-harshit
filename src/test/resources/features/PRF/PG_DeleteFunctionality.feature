@PRF @document_type=4-way
@ProductGroupDelete @DMS-2109
Feature: Product Group Delete functionality with empty and product lines data.

    Scenario:User creates an empty product group, delete it and recreates the same
        Given User is on the Dashboard page and navigate to Product Group
        When User clicks on Create Product Group
        And User enters the Product group name
            | Product Group Name         |
            | Test_Automation_Empty_TBD  |
        And Select the Organisation Name
            | Organisation Name |
            | All               |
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
            | Product Group Name         |
            | Test_Automation_Empty_TBD  |
        And Select the Organisation Name
            | Organisation Name |
            | All               |
        And Click on Submit
        And verifies the Product Group created notification pop up
        And verifies the Product Group
        And User clicks on search for the product group to update
            | Product group       |
            | Test_Automation_Empty_TBD |

    Scenario:User selects an existing empty product group, delete it and validates the same
        Given User is on the Dashboard page and navigate to Product Group
        Then User clicks on search for the product group to update
            | Product group             |
            | Test_Automation_Empty_TBD |
        Then User clicks on PG delete button
        And verifies the Product Group deleted notification pop up
        And User clicks on search for the product group to update
            | Product group       |
            | Test_Automation_Empty_TBD |
        And User validates no record found

    Scenario:User creates a product group with data, delete it and recreates the same
        Given User is on the Dashboard page and navigate to Product Group
        When User clicks on Create Product Group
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

    Scenario:User selects an existing product group with data, delete it and validates the same
        Given User is on the Dashboard page and navigate to Product Group
        Then User clicks on search for the product group to update
            | Product group             |
            | Test_Automation_TBD       |
        Then User clicks on PG delete button
        And verifies the Product Group deleted notification pop up
        And User clicks on search for the product group to update
            | Product group       |
            | Test_Automation_TBD |
        And User validates no record found