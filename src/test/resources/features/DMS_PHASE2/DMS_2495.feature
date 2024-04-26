@dmsphase2
@document_type=3-way
@smoke
@DMS-2495
Feature: DMS-2495 As a user I should be able to apply the USP in bulk to the relative documents
# In first 2 Scenarios we are going to create USP template with random PB & Client combination if combination is present TC will fail
#  If we create USP template but there is impacted documents are not present TC will fail

    @TC-2612 @TC-2613
    Scenario: Validate User is able to see pop-up after creating USP Rider template
      Given User is on document screen
      And User is on USP Rider Template screen
      When User is redirected to USP Rider Template listing screen
      And Clicks on Create New Template button
      And User should be redirected to create new USP Rider Template screen
      And User will select doc type on Create USP Template screen
      And User will select random LEI in PB dropdown on Create USP Template screen
      And User will select random LEI in Client dropdown on Create USP Template screen
      And User will enter PB Contact on Create USP Template screen
        |Contact|
        |76543210|
      And User will insert word clause on Create USP Template screen
      And User will enter LEI in search and add fund
        |Lei|
        |Automation_test|
      And User will select all YES options for PB counterparties added
      And Clicks on Submit Button of Create USP Template screen
      Then verify user can see popup with yes and no buttons

    @TC-2614
    Scenario: Validate functionality if No button is clicked on pop-up elements visible after creating USP Rider template
      Given User is on document screen
      And User is on USP Rider Template screen
      When User is redirected to USP Rider Template listing screen
      And Clicks on Create New Template button
      And User should be redirected to create new USP Rider Template screen
      And User will select doc type on Create USP Template screen
      And User will select random LEI in PB dropdown on Create USP Template screen
      And User will select random LEI in Client dropdown on Create USP Template screen
      And User will enter PB Contact on Create USP Template screen
        |Contact|
        |76543210|
      And User will insert word clause on Create USP Template screen
      And User will enter LEI in search and add fund
        |Lei|
        |Automation_test|
      And User will select all YES options for PB counterparties added
      And Clicks on Submit Button of Create USP Template screen
      Then verify user can see popup with yes and no buttons
      And Click on No button of popup
      And Verify user is on USP Rider Template listing screen

    @TC-2615 @TC-2616
    Scenario: Validate functionality if Yes button is clicked on pop-up elements visible after creating USP Rider template
      Given User is on document screen
      And User is on USP Rider Template screen
      When User is redirected to USP Rider Template listing screen
      And Clicks on Create New Template button
      And User should be redirected to create new USP Rider Template screen
      And User will select doc type on Create USP Template screen
      And User will select random LEI in PB dropdown on Create USP Template screen
      And User will select random LEI in Client dropdown on Create USP Template screen
      And User will enter PB Contact on Create USP Template screen
        |Contact|
        |76543210|
      And User will insert word clause on Create USP Template screen
      And User will enter LEI in search and add fund
        |Lei|
        |Automation_test|
      And User will select all YES options for PB counterparties added
      And Clicks on Submit Button of Create USP Template screen
      Then verify user can see popup with yes and no buttons
      And Click on Yes button of popup
      And Verify user is on Impacted Documents screen
      And Verify elements on Impacted Documents screen

  @TC-2617 @TC-2618
    Scenario: Validate User able to select documents on the drawer
    Given User is on document screen
    And Navigate to Bulk request screen
    And Verify user is on bulk request screen
    And Verify Select Document Action dropdown is present
    And Select Apply USP Rider from Document Action dropdown
    Then Verify only Apply USP Rider is present under action type column


   @TC-2619 @TC-2727
    Scenario:Verify update journey when clicked Yes on pop-up after submit button
     Given User is on document screen
     And Click on USP rider template tab under Groups & Template tab
     And select one usp template with impacted documents
     And Click on update button to update USP template
     And Make changes in template and click on submit button
     When Verify user is on Impacted Documents screen
     And select impacted document
     And Click on Apply button on Impacted Documents screen
     And Verify user is on lite user alert screen
     And Click on Submit button on lite user alert screen
     Then Verify user is on bulk request screen