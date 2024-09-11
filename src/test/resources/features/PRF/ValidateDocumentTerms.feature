@PRF @document_type=4-way
@DocumentTerms

@TC-2482,2484
Feature: Renaming of 'Legal Term' changed to 'Document Terms' : DMS-1384
  Scenario: Validate renaming on while 4 Ways Document creation and on submit & preview tab
    Given User is on Document Page
    When User clicks on Create New Document
    And User select document type,acting as
      | Document Type | Acting As |
      | 4 Way         | PB        |
    And User select unique parties as Client1,PrimeBroker2
      | Clients 1    | Prime Broker 2 |
      |CARBON STREAMING CORPORATION |  CHOWGULE AND COMPANY PRIVATE LIMITED    |
    And User clicks on Next button
    Then Verify renaming of Legal term to document terms
    And User clicks on Preview & Submit tab
    Then Verify renaming of Legal term to document terms on final submit & preview

  Scenario: Validate renaming while editing 4 Ways Document.
    Given User is on Document Page
    When User set the filter on the all document screen
      |filter|
      |draft |
    And user clicks on Document Edit icon
    Then Verify renaming of Legal term to document terms

  Scenario: Validate renaming while Document template creation
    Given User will go to Document template screen
    When User will be redirected to create screen after clicking create New template button
    And User input details to create a new Document Template
      | Template Name      | Organisation          | Doc Type |
      | TestDemoTemp0803 | ATLANTIC EQUITIES LLP | 4 way    |
    And User will click next and gets redirected to other create screen
    Then Verify renaming of Legal term to document terms

  @TC-2487
  Scenario: Validate renaming while Document template updation
    Given User will go to Document template screen
    When User will search for the document template
      | Document Name   |
      | TestDemoTemp0803 |
    And User will reach the document template update screen
    Then Verify renaming of Legal term to document terms

@TC-2491
  Scenario: Validate renaming while comparing Draft Document.
    Given User is on Document Page
    When User set the filter on the all document screen
      |filter|
      |draft |
    And User will click on the compare button
    Then User is on document compare screen
    Then Verify renaming of Legal term to document terms in document comparison

Scenario: Validate renaming while downloading an Enforced Document.
  Given User is on Document Page
  When User set the filter on the all document screen
    |filter|
    |Enforced |
  And User clicks on the download button
  And User validates the file is downloaded




