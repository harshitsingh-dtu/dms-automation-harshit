@DMS-495
  @smoke @document
  @singleedit
  Feature: Validating workflow for Single Edit Documents




    @TC-162
    Scenario: Verify if edit action is enabled for documents

      Given User is on the all document screen
      When User set the filter for which edit button should be visible
      |filter|
      |draft|
      Then Edit button should be visible for all the documents on the screen






    Scenario: Verify edit popup window for documents in draft

      Given User is on the all document screen
      When User will set the filter as draft
      |filter|
      |Draft|
      And Search for document and click on edit button on the all document screen
        | document ID |
        |4W-221309-A |
      Then Edit popup window should appear






    @TC-164
    Scenario: Verify edit button is visible for Enforced documents

      Given User is on the all document screen
      When user will set filter as Enforced
      |filter|
      |Enforced|
      And Search for document on the all document screen
      |document ID|
      |4W-141362-A|
      Then Edit button should be visible on the all document screen






    Scenario: Verify new version id created when on Edit screen

      Given User is on the all document screen
      When User set the filter on the all document screen
        |filter|
        |enforced|
        And Search for document and click on edit button on the all document screen
        |document ID|
        |4W-097407-A|
      And User select Acting as in the edit pop up screen
        |acting as|
        |OSTTRA|
      And User select Action type in the edit pop up screen
        |action type|
        |EDIT APPROVAL WORKFLOW|
      And Get the old version and click on the submit button, and check the new version created on the edit screen for the document







    @TC-164
    Scenario: Verify edit button is visible for Rejected documents

      Given User is on the all document screen
      When user will set filter as rejected
      |filter|
      |rejected|
      And Search for document on the all document screen
      |document ID|
      |4W-636620-A|
      Then Edit button should be visible on the all document screen






    @TC-164
    Scenario: Verify edit button not visible for in-approval

      Given User is on the all document screen
      When user will set filter as in approval
      |filter|
      |in-approval|
      And Search for document on the all document screen
      |document ID|
      |4W-980461-A|
      Then Edit button should not be visible for all the documents on the screen






    @TC-164
    Scenario: Verify edit button not visible for approved

      Given User is on the all document screen
      When user will set filter as approved
      |filter|
      |approved|
      And Search for document on the all document screen
      |document ID|
      |4W-274479-A|
      Then Edit button should not be visible for all the documents on the screen





    @TC-164
    Scenario: Verify edit button not visible for expired

      Given User is on the all document screen
      When user will set filter as expired
      |filter|
      |expired|
      And Search for document on the all document screen
      |document ID|
      |4W-782239-A|
      Then Edit button should not be visible for all the documents on the screen





    @TC-164
    Scenario: Verify edit button not visible for terminated

      Given User is on the all document screen
      When user will set filter as terminated
      |filter|
      |terminated|
      And Search for document on the all document screen
      |document ID|
      |4W-026424-A|
      Then Edit button should not be visible for all the documents on the screen




#    @TC-164 @Bug_DMS-1362
#    Scenario: Verify edit button not visible for Deleted
#
#      Given User is on the all document screen
#      When user will set filter as deleted
#      |filter|
#      |deleted|
#      And Search for document on the all document screen
#      |document ID|
#      |DOC-4W-632706-A|
#      Then Edit button should not be visible for all the documents on the screen








    @TC-164
    Scenario: Verify edit button not visible for Cancelled

      Given User is on the all document screen
      When user will set filter as cancelled
        |filter|
        |cancelled|
      And Search for document on the all document screen
      |document ID|
      |DOC-4W-632706-A|
      Then Edit button should not be visible for all the documents on the screen








    @TC-162
    Scenario:  Verify edit popup window for documents

      Given User is on the all document screen
      When User set the filter expect in approval
        |filter|
        |Enforced|
    And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
      Then Verify User reaches on edit pop up window
      And Current version ID is visible
      And Document type is visible
      And Edit pop up window asking acting as and action type dropdowns should be visible
      And Cancel button should be visible
      And Submit button should be visible





#  DMS-1246 bug search document/version ID
#  DMS-1158 bug search user

    @TC-162
  Scenario: Verify edit of approval workflow

    Given User is on the all document screen
    When User set the filter expect in approval
      |filter|
      |Enforced|
    And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
    And Edit pop up window asking acting as and action type dropdowns should be visible
    And User select Acting as in the edit pop up screen
      | acting as |
      | citigroup |
      And User select Action type in the edit pop up screen
    |action type|
    |EDIT APPROVAL WORKFLOW|
    And click on the submit button on the edit pop up screen
    Then All the tabs expect approval workflow and preview will be disabled





    @TC-162
    Scenario: Verify edit of enforcement rules

      Given User is on the all document screen
      When User set the filter expect in approval
        |filter|
        |Enforced|
    And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
      And Edit pop up window asking acting as and action type dropdowns should be visible
      And User select Acting as in the edit pop up screen
        | acting as |
        | citigroup         |
      And User select Action type in the edit pop up screen
        |action type|
        |EDIT ENFORCEMENT RULES|
      And click on the submit button on the edit pop up screen
      Then All the tabs expect enforcement rules and preview will be disabled





    @TC-162
    Scenario: Verify edit of legal terms

      Given User is on the all document screen
        When User set the filter expect in approval
          |filter|
          |Enforced|
    And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
        And Edit pop up window asking acting as and action type dropdowns should be visible
        And User select Acting as in the edit pop up screen
          | acting as |
          | citigroup |
      And User select Action type in the edit pop up screen
          |action type|
          |EDIT LEGAL TERMS|
        And click on the submit button on the edit pop up screen
        Then All the tabs expect legal terms and preview will be disabled





    @TC-162
    Scenario: Verify edit of Limit scope

          Given User is on the all document screen
          When User set the filter expect in approval
            |filter|
            |Enforced|
    And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
          And Edit pop up window asking acting as and action type dropdowns should be visible
          And User select Acting as in the edit pop up screen
            | acting as |
            | citigroup         |
      And User select Action type in the edit pop up screen
            |action type|
            |EDIT LIMIT|
          And click on the submit button on the edit pop up screen
          Then All the tabs expect Limit scope and preview will be disabled




    @TC-162
    Scenario: Verify edit of Auth scope

      Given User is on the all document screen
      When User set the filter expect in approval
        |filter|
        |enforced|
    And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
      And Edit pop up window asking acting as and action type dropdowns should be visible
      And User select Acting as in the edit pop up screen
        | acting as |
        | citigroup |
      And User select Action type in the edit pop up screen
        | action type     |
        | remove products |
      And click on the submit button on the edit pop up screen
      Then All the tabs expect Auth scope and preview will be disabled





    Scenario: Verify edit screen for draft documents
      Given User is on the all document screen
      When User set the filter expect in approval
        |filter|
        |draft|
    And Search for document version and click on edit button on the all document screen
      |document ID|
      |4W-009957-A-001|
    Then All the tabs will be enabled on the edit screen





    @TC-165
    Scenario: Verify the Approval workflow flow for the Single Edit Document

        Given User is on the all document screen
        When User set the filter on the all document screen
      |filter|
      |enforced|
        And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
        And User select Acting as in the edit pop up screen
          | acting as |
          | citigroup |
      And User select Action type in the edit pop up screen
          |action type|
          |EDIT APPROVAL WORKFLOW|
        And click on the submit button on the edit pop up screen
        Then User performs approval workflow for the Single edit document and submit





      Scenario: Verify the Approval workflow flow for the Single Edit Document - Draft filter
        Given User is on the all document screen
        When User set the filter on the all document screen
          |filter|
          |draft|
        And Search for document version and click on edit button on the all document screen
      |document ID|
      |4W-009957-A-001|
        Then User performs approval workflow for the Single edit document and submit





    @TC-166
    Scenario: Verify the Enforcement rules for the Single Edit Document

      Given User is on the all document screen
      When User set the filter on the all document screen
        |filter|
        |enforced|
        And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
      And User select Acting as in the edit pop up screen
        | acting as |
        | citigroup |
      And User select Action type in the edit pop up screen
        |action type|
        |EDIT ENFORCEMENT RULES|
      And click on the submit button on the edit pop up screen
      Then User performs Enforcement rules for the Single edit document and submit



    Scenario: Verify the Enforcement rules for the Single Edit Document - Draft filter

        Given User is on the all document screen
        When User set the filter on the all document screen
      |filter|
      |Draft |
        And Search for document version and click on edit button on the all document screen
      |document ID|
      |4W-009957-A-001|
      Then User performs Enforcement rules for the Single edit document and submit





    @TC-167
    Scenario: Verify the legal terms for the Single Edit Document

      Given User is on the all document screen
      When User set the filter on the all document screen
        |filter|
        |enforced|
        And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
      And User select Acting as in the edit pop up screen
        | acting as |
        | citigroup |
      And User select Action type in the edit pop up screen
        |action type|
        |EDIT LEGAL TERMS|
      And click on the submit button on the edit pop up screen
      Then User performs legal terms for the Single edit document and submit




    Scenario: Verify the legal terms for the Single Edit Document - Draft filter

      Given User is on the all document screen
      When User set the filter on the all document screen
      |filter|
      |draft |
        And Search for document version and click on edit button on the all document screen
      |document ID|
      |4W-009957-A-001|
      Then User performs legal terms for the Single edit document and submit
        | Legal Terms      |
        | Sample test text |





    @TC-168
    Scenario: Verify the remove currency for the Auth scope in the Single Edit Document

      Given User is on the all document screen
      When User set the filter on the all document screen
        |filter|
        |enforced|
        And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
      And User select Acting as in the edit pop up screen
        | acting as |
        | citigroup |
      And User select Action type in the edit pop up screen
        |action type|
        |REMOVE CURRENCY|
      And click on the submit button on the edit pop up screen
      Then User performs remove currency for the Auth scope in the Single edit document and submit




    Scenario: Verify the add currency for the Auth scope in the Single Edit Document

      Given User is on the all document screen
      When User set the filter on the all document screen
        |filter|
        |enforced|
        And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
      And User select Acting as in the edit pop up screen
        | acting as |
        | citigroup |
      And User select Action type in the edit pop up screen
        |action type|
        |REMOVE CURRENCY|
      And click on the submit button on the edit pop up screen
      Then User performs add currency for the Auth scope in the Single edit document and submit





    Scenario: Verify the remove currency for the Auth scope in the Single Edit Document - Draft filter

      Given User is on the all document screen
      When User set the filter on the all document screen
      |filter|
      |draft |
        And Search for document version and click on edit button on the all document screen
      |document ID|
      |4W-009957-A-001|
      Then User performs remove currency for the Auth scope in the Single edit document and submit





    Scenario: Verify the add currency for the Auth scope in the Single Edit Document - Draft filter

      Given User is on the all document screen
      When User set the filter on the all document screen
        |filter|
        |draft |
      And Search for document version and click on edit button on the all document screen
      |document ID|
      |4W-009957-A-001|
      Then User performs add currency for the Auth scope in the Single edit document and submit



    @TC_169
      Scenario: Verify the remove products for the Limit scope in the Single Edit Document
      Given User is on the all document screen
      When User set the filter on the all document screen
        |filter|
        |enforced|
        And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
      And User select Acting as in the edit pop up screen
        | acting as |
        | citigroup |
      And User select Action type in the edit pop up screen
        |action type|
        |EDIT LIMIT|
      And click on the submit button on the edit pop up screen
      Then User performs remove products for the Limit scope in the Single edit document and submit





    Scenario: Verify the add products for the Limit scope in the Single Edit Document
      Given User is on the all document screen
      When User set the filter on the all document screen
      |filter|
      |enforced|
        And Search for document and click on edit button on the all document screen
      |document ID|
      |4W-606570-A|
      And User select Acting as in the edit pop up screen
        | acting as |
        | citigroup |
      And User select Action type in the edit pop up screen
        |action type|
        |EDIT Limit|
      And click on the submit button on the edit pop up screen
      Then User performs add products for the Limit scope in the Single edit document and submit



    Scenario: Verify the remove products for the Limit scope in the Single Edit Document- Draft filter
      Given User is on the all document screen
      When User set the filter on the all document screen
      |filter|
      |Draft |
      And Search for document version and click on edit button on the all document screen
      |document ID|
      |4W-009957-A-001|
      Then User performs remove products for the Limit scope in the Single edit document and submit


    Scenario: Verify the add products for the Limit scope in the Single Edit Document- Draft filter
      Given User is on the all document screen
      When User set the filter on the all document screen
      |filter|
      |Draft |
      And Search for document version and click on edit button on the all document screen
      |document ID|
      |4W-009957-A-001|
      Then User performs add products for the Limit scope in the Single edit document and submit






