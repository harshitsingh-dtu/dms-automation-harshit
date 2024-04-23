@PRF @document_type=4-way
@CopyDocument
Feature: Copying an enforced document and validating the copied data : DMS- 1440

Scenario: User copies an enforced document and validates the field values - Should run after Documentcreation.feature TC-2 only
    Given User is on Document Page
    Then User set the filter for which edit button should be visible
        |filter|
        |Enforced|
    Given User validates the Copy icon and clicks on it
    Then User validates document type
    Then User select acting as
        | Acting As |
        | PB        |
    Then User validate the allowed currency
    Then Verifies the Document Template field
    When User select unique parties as Client1,PrimeBroker2
        | Clients 1    | Prime Broker 2 |
        |CHOWGULE AND COMPANY PRIVATE LIMITED |  CHECKOUT PAYMENTS GROUP LIMITED        |
    Then User clicks on Next button
    Then User clicks on Next button
    Then User validates the enforcement data
    Then Verify renaming of Legal term to document terms
    Then User clicks on Next button
    Then User validates the Document terms data
    Then User validates Auth Scope data
    Then User clicks on Next button
    Then User validates participants in Limit Scope
    Then User Final Preview & Submit the Document
    Then User waits for some time, refreshes the page and validates the status


Scenario: Validate renaming while editing 4 Ways Document.
    Given User is on Document Page
    When User set the filter on the all document screen
        |filter|
        |draft |
    Then user validates copy icon should not be there
