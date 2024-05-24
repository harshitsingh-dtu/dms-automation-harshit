@smoke
@regression
@document_type=4-way
@document_type=3-way
@half2
Feature: DMS-2201 USP Rider template should be added to the Preview/Submit and view as PDF version of the document

  @TC-2375 @TC-2382 @TC-2607
  Scenario: New Document Verify USP rider tab is visible in the preview and Submit section submitting any document
    Given User is on the all document screen
    When User will select USP Rider status on document listing screen
      |USP Status|
      |Up To Date|
    And User will click on Edit icon
    And User will click on USP Rider tab on document screen
    And User will click on create new on USP Rider tab if visible
    Then User will click on next button and redirected to preview and submit screen
    And USP Rider tab and view as PDF button should be visible under preview and submit section
    And Click on view as PDF button on preview and submit screen
    Then Corresponding information of USP Rider should be visible on view as PDF screen

  @TC-2376 @TC-2379
  Scenario: Enforced Document Verify USP rider tab is visible in the preview and Submit section submitting any document
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Enforced|
    And User will click on Edit icon
    Then User will select Acting as on Enforced confirmation popup
    And User will select Action type and click submit
      |Action type|
      |EDIT DOCUMENTS|
    Then User should be redirected to edit screen for enforced documents
    And User will click on the enforcement rules tab
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Immediate        |Schedule           |5     |Hours  |
    And User will click on the next button and reached the Legal term Screen
    And User will click on limit Scope tab
    And User select limits in Limit Scope
    * User will input the Calculation Type
      | Calculation Type |
      | DSL              |
    * User will input the Limit Value
      | Limit Value |
      | 4           |
    * User will input the Netting Type
      | Netting Type |
      | Greater      |
    * User will input the Delta
      | Delta |
      | No    |
    * User will input the Product family
      | Product Family |
      | Cash           |
    * User will input the Exclude CLS from calculation
      | Exclude CLS |
      | No          |
    And User will click on preview and submit tab
    And USP Rider tab and view as PDF button should be visible under preview and submit section

  @TC-2377
  Scenario: Draft Document Verify USP rider tab is visible in the preview and Submit section submitting any document
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Draft|
    And User will select document action
      |Document Action|
      |Edit Documents |
    And User will click on Edit icon
    Then User should be redirected to edit screen for draft documents
    And User will click on the enforcement rules tab
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Immediate        |Schedule           |5     |Hours  |
    And User will click on the next button and reached the Legal term Screen
    And User will click on limit Scope tab
    And User select limits in Limit Scope
    * User will input the Calculation Type
      | Calculation Type |
      | DSL              |
    * User will input the Limit Value
      | Limit Value |
      | 4           |
    * User will input the Netting Type
      | Netting Type |
      | Greater      |
    * User will input the Delta
      | Delta |
      | No    |
    * User will input the Product family
      | Product Family |
      | Cash           |
    * User will input the Exclude CLS from calculation
      | Exclude CLS |
      | No          |
    And User will click on preview and submit tab
    And USP Rider tab and view as PDF button should be visible under preview and submit section

  @TC-2378
  Scenario: For any Document Action Verify USP rider tab data is same as preview and Submit section
    Given User is on the all document screen
    When User will select USP Rider status on document listing screen
      |USP Status|
      |Up To Date|
    And User will click on Edit icon
    And User will click on preview and submit tab
    Then User will redirected to preview and submit screen
    Then User will click on USP Rider tab under preview and submit section
    And Validate information present on USP Rider under preview and submit section and USP Rider tab should match

  @TC-2383
  Scenario: For any Document Action Verify USP Rider data format in preview and Submit section
    Given User is on the all document screen
    When User will select USP Rider status on document listing screen
      |USP Status|
      |Up To Date|
    And User will click on Edit icon
    And User will click on preview and submit tab
    Then User will redirected to preview and submit screen
    When User will click on USP Rider tab under preview and submit section
    Then Corresponding information of USP Rider should be visible on preview and submit screen




