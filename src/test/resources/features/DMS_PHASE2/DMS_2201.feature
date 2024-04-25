@smoke
@regression
@document_type=4-way
@document_type=3-way

Feature: DMS-2201 USP Rider template should be added to the Preview/Submit and view as PDF version of the document

  @TC-2375 @TC-2382
  Scenario: New Document Verify USP rider tab is visible in the preview and Submit section submitting any document
    Given User is on the all document screen
    When User will click on Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |Client   |
    Then user is able to see corresponding parties
    And User will select parties all required parties
      |PrimeBroker-1 |
      |CITIGROUP INC.|
    And user will click on next button and redirected to edit document screen
    And user is able to see approval workflow tab and their respective information
    And User will also be able to see USP Rider tab on the create document screen
    And User will click on the enforcement rules tab
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Immediate        |Schedule           |5     |Hours  |
    And User will click on the next button and reached the Legal term Screen
    And User will enter terms in Legal Terms
      | Legal Terms |
      | Sample test |
    And User add Auth line in Auth Scope
    * User will select the Auth Product Group
      | Auth Product Group |
      |Sample_test1|
    * User will add the Currencies group
      | Currencies Group |
      |sample_currency2|
    * User will input the Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select the tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    * User will click on Add Auth Line and click Next
    And User select limits in Limit Scope
    * User will input the Calculation Type
      | Calculation Type |
      | NOP              |
    * User will input the Limit Value
      | Limit Value |
      | 2           |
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
    And User will click on create new on USP Rider tab
    And User will enter PB Contact on Create USP Template screen
      |Contact|
      |76543210|
    And User will insert word clause on Create USP Template screen
    And User will enter LEI in search and add fund
      |Lei|
      |Automation_test|
    And User will select all YES options for PB counterparties added
    And Clicks on Submit Button of Create USP Template screen
    And User will select checkbox of USP Rider ID and click next
    Then User will redirected to preview and submit screen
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
    When User will click on Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
    Then user is able to see corresponding parties
    And User will select parties all required parties
      |PrimeBroker-1 |
      |ANAND BHAWAN|
    And user will click on next button and redirected to edit document screen
    And user is able to see approval workflow tab and their respective information
    And User will also be able to see USP Rider tab on the create document screen
    And User will click on the enforcement rules tab
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Immediate        |Schedule           |5     |Hours  |
    And User will click on the next button and reached the Legal term Screen
    And User will enter terms in Legal Terms
      | Legal Terms |
      | Sample test |
    And User add Auth line in Auth Scope
    * User will select the Auth Product Group
      | Auth Product Group |
      |Sample_test1|
    * User will add the Currencies group
      | Currencies Group |
      |sample_currency2|
    * User will input the Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select the tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    * User will click on Add Auth Line and click Next
    And User select limits in Limit Scope
    * User will input the Calculation Type
      | Calculation Type |
      | NOP              |
    * User will input the Limit Value
      | Limit Value |
      | 2           |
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
    And User will click on create new on USP Rider tab
    And User will enter PB Contact on Create USP Template screen
      |Contact|
      |76543210|
    And User will insert word clause on Create USP Template screen
    And User will enter LEI in search and add fund
      |Lei|
      |Automation_test|
    And User will select all YES options for PB counterparties added
    And Clicks on Submit Button of Create USP Template screen
    And User will select checkbox of USP Rider ID and click next
    Then User will redirected to preview and submit screen
    Then User will click on USP Rider tab under preview and submit section
    And Validate information present on USP Rider under preview and submit section and USP Rider tab should match

  @TC-2383
  Scenario: For any Document Action Verify USP Rider data format in preview and Submit section
    Given User is on the all document screen
    When User will click on Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
    Then user is able to see corresponding parties
    And User will select parties all required parties
      |PrimeBroker-1 |
      |ANAND BHAWAN|
    And user will click on next button and redirected to edit document screen
    And user is able to see approval workflow tab and their respective information
    And User will also be able to see USP Rider tab on the create document screen
    And User will click on the enforcement rules tab
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Immediate        |Schedule           |5     |Hours  |
    And User will click on the next button and reached the Legal term Screen
    And User will enter terms in Legal Terms
      | Legal Terms |
      | Sample test |
    And User add Auth line in Auth Scope
    * User will select the Auth Product Group
      | Auth Product Group |
      |Sample_test1|
    * User will add the Currencies group
      | Currencies Group |
      |sample_currency2|
    * User will input the Auth Tenor value
      | Auth Value |
      | 3          |
    * User will select the tenor in Auth Tenor
      | Auth Tenor |
      | Years      |
    * User will click on Add Auth Line and click Next
    And User select limits in Limit Scope
    * User will input the Calculation Type
      | Calculation Type |
      | NOP              |
    * User will input the Limit Value
      | Limit Value |
      | 2           |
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
    And User will click on create new on USP Rider tab
    And User will enter PB Contact on Create USP Template screen
      |Contact|
      |76543210|
    And User will insert word clause on Create USP Template screen
    And User will enter LEI in search and add fund
      |Lei|
      |Automation_test|
    And User will select all YES options for PB counterparties added
    And Clicks on Submit Button of Create USP Template screen
    And User will select checkbox of USP Rider ID and click next
    Then User will redirected to preview and submit screen
    When User will click on USP Rider tab under preview and submit section
    Then Corresponding information of USP Rider should be visible on preview and submit screen




