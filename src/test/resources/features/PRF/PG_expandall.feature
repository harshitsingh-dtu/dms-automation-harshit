@PRF
@documentdummy
Feature: Document template create new template workflows

Scenario:User is able to create a template
Given User is on the Dashboard page and navigate to Product Group
When User clicks on search for the product group to update
    | Product group       |
    | TestDemoTemp0802    |
And Clicks on update button
#And User click on Expand all button  -To be written
#    And USer should be able to see all the expanded