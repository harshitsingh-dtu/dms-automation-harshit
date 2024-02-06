@DMS-376 @DMS-698 @DMS-809
 @document
@pagevalidation
@Bug/DMS-1331
@dmsphase1
Feature: Workflow for Document Page Validation

  @*
  Scenario: User is able to navigate to Document Page
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User is able to select Document
    And Verifies the Documents Page
  @*
  Scenario: User is able validate all the elements on the all document screen
    Given User is on the all document screen
    Then User can see button bulk action
    And User can see create new document button
    And User can see pending approval status
    And User can see query builder
    And User can see predictive search bar
    And User can see all the filters on the document screen
    And User can see all the columns in the document listing screen
    And User can see the track button on the document screen
#    And User can see icons on the document screen
    And User can see pagination on the document screen

#  Scenario: User is able to see all the icons in the icon container on the document screen
#    Given User is on the all document screen
#    When User scroll to the foot of the screen
#    Then User is able to see the Edit button
#    And User is able to see the Approve button
#    And User is able to see the Reject button
#    And User is able to see the Copy button
#    And User is able to see the Cancel button
#    And User is able to see the Compare button
#    And User is able to see the Delete button
#    And User is able to see the Terminate button
#    And User is able to see the Download button

  Scenario: User is able to reach the track screen
    Given User is on the all document screen
    When User will search using Document ID on All Document listing screen
      |document ID|
      |4W-675352-A|
    When User will click on Track button on the document screen
    Then User will be redirected to the track screen

  Scenario: Verify the search functionality of all document listing screen
    Given User is on the all document screen
    When User will search using Document ID on All Document listing screen
      |document ID|
      |4W-675352-A|
    Then corresponding search results is displayed on the all document listing screen

  Scenario: Verify pagination
    Given User is on the all document screen
    Then User can see showing page
    And User can see Records per page
    And User can see Current read count
    And when the user is on the first page then prev button should be disabled
    And when the user is on the last page then next button should be disabled

#  Scenario: User is able to delete the document
#    Given User is on the all document screen
#    When User will search for the document ID to be deleted
#      | document ID |
#      |4W-281905-A|
#    And User will click on the delete button
#    Then User will give the confirmation to delete the document
  @bulkedit
  Scenario: Verify approve comfirmation pop-up screen
    Given User is on the all document screen
    When User will search the document to be approved
      |document ID|
      |4W-085748-A|
    And User will click on the approve button
    Then User is able to see document details on the Approve confirmation pop up
    And User is able to see Acting as on the Approve confirmation pop up
    And User is able to see Approval group on the Approve confirmation pop up
#    And User is able to see Action type on the Approve confirmation pop up
    And User is able to see cancel and submit button on the Approve confirmation pop up

  @bulkedit
  Scenario: User is able to approve the document
    Given User is on the all document screen
    When User will search the document to be approved
      |document ID|
      |4W-085748-A|
    And User will click on the approve button
    Then User will select Acting as on the Approve confirmation pop up
      |acting as|
      |anand bhawan|
    And User will select Approval group on the Approve confirmation pop up
      |Approval group|
      |test__approval@group|
    And User will click submit button on the Approve confirmation pop up


  @bulkedit
  Scenario: Verify reject confirmation pop-up screen
    Given User is on the all document screen
    When User will search the document to be rejected
      |document ID|
      |4W-394359-A|
    And User will click on the reject button
    Then User is able to see document details on the reject confirmation pop up
    And User is able to see Acting as on the reject confirmation pop up
    And User is able to see Approval group on the Approve confirmation pop up
#    And User is able to see Action type on the reject confirmation pop up
    And User is able to see cancel and submit button on the reject confirmation pop up

  @bulkedit
  Scenario: User is able to reject the document
    Given User is on the all document screen
    When User will search the document to be rejected
      |document ID|
      |4W-394359-A|
    And User will click on the reject button
    Then User will select Acting as on the reject confirmation pop up
      |acting as|
      |anand bhawan|
#      And User will select Action type on the reject confirmation pop up
#        |action type|
#        |null|
    And User will select Approval group on the Approve confirmation pop up
      |Approval group|
      |test__approval@group|
    And User will click submit button on the reject confirmation pop up


  Scenario: Verify the cancel confirmation pop-up
    Given User is on the all document screen
    When User will search the document to be cancelled
      |document ID|
      |4W-155254-A|
    And User will click on the cancel button
    Then User can see the cancel confirmation pop up

  Scenario: User is able to cancel the document
    Given User is on the all document screen
    When User will search the document to be cancelled
      |document ID|
      |4W-155254-A|
    And User will click on the cancel button
    Then User will give the confirmation to cancel the document


  Scenario: Verify the terminate confirmation pop-up
    Given User is on the all document screen
    When User will search the document to be terminated
      | document ID |
      |DN-740181-A|
    And User will click on the terminate button
    Then User is able to see document details on the terminate confirmation pop up
    And User is able to see Acting as on the terminate confirmation pop up
    And User is able to see Action type on the terminate confirmation pop up
    And User is able to see cancel and submit button on the terminate confirmation pop up


  Scenario: User is able to terminate the document
    Given User is on the all document screen
    When User will search the document to be terminated
      |document ID|
      |DN-740181-A|
    And User will click on the terminate button
    Then User will select Acting as on the terminate confirmation pop up
      |acting as|
      |citigroup|
#    And User will select Action type on the terminate confirmation pop up
#      |action type|
#      |           |
    And User will click submit button on the terminate confirmation pop up



  Scenario: Verify the compare screen
    Given User is on the all document screen
    When User will search the document to be compared
      |document ID|
      |4W-055430-A|
    And User will click on the compare button
    Then User is on document compare screen
    And User can see the Enforced version of the document
    And User can see the current version of the document