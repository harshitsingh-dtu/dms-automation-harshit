@DMS-15 @DMS-117 @DMS-652
@smoke
Feature: Workflow for Updating Product Group
  Scenario: User is able to update an existing Product Group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on search for the product group to update
      | Product group        |
      | TestDemoTemp21062020 |
    And Clicks on update button
    Then User update the asset class, product family, product to update the group
      | Asset Class | Product Family  | Product |
      | FX          | Vanilla Options | Swap    |
    And Clicks on Submit Button

  Scenario: User is able to add New Product Group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on search for the product group to add
      | Product group        |
      | TestDemoTemp21062020 |
    And Clicks on update button
    Then User Add Asset Class, Product Family, Product to the product group
      | Asset Class | Product Family | Product |
      | FX          | Exotic Options | Future  |
    And Clicks on Submit Button

  Scenario: User is able to delete an existing Product Group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on search for the product group to add
      | Product group        |
      | TestDemoTemp21062020 |
    And Clicks on update button
    Then User Deletes Product Line to the product group
    And Clicks on Submit Button