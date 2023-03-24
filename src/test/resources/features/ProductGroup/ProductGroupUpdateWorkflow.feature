@15 @117 @652
Feature: Workflow for Updating Product Group

  @smoke
  Scenario: User is able to update an existing Product Group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on search for the product group to update
    |product group|
    |demo123|
    And Clicks on update button
    Then User update the product line to update the group
    And Clicks on Submit Button

  @smoke
  Scenario: User is able to add New Product Group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on search for the product group to add
    And Clicks on update button
    Then User Add New Product Line to the product group
    And Clicks on Submit Button

  @smoke
  Scenario: User is able to delete an existing Product Group
    Given User is on the Dashboard page and navigate to Product Group
    When User clicks on search for the product group to add
    And Clicks on update button
    Then User Deletes Product Line to the product group
    And Clicks on Submit Button