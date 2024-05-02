@smoke
@document_type=4-way
@document_type=3-way

Feature: DMS-2026 Add general terms and the list of funds to the pdf version of the document

  @TC-2262 #Data Dependent
  Scenario: Validate General Tab is visible in Document preview
    Given User is on the all document screen
    When Search for document version ID
      |document version ID|
      |DN-561510-A-022|
    And Click on document version ID under document version column
    Then User should be able to see General terms fields and corresponding information in the Document preview

  @TC-2263
  Scenario: Validate Funds is visible in Document preview
    Given User is on the all document screen
    When User will select document action
      |Document Action|
      |Edit Documents|
    And User set the filter for Doc type
      |doc type|
      | 4 Way |
    When User will click on Edit icon
    And User will be able to add funds for Client 1 if not added
      |Funds|
      |3243575 CANADA INC.|
    And User will click on Save As Draft and search document version ID
    And Click on document version ID under document version column
    Then User will scroll to appendix section of PDF and able to see funds

  @TC-2264 #Data Dependent
  Scenario: Enforced Documents-Validate User is able to view General Terms in pdf for preview/submit tab
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Enforced|
    And Search for document version ID
      |document version ID|
      |DN-478531-A-008|
    Then User will click on Edit icon
    And User will select Acting As on popup screen
    And User will select Action type and click submit
      |Action type|
      |EDIT DOCUMENTS|
    When User will click on preview and submit tab
    And Click on view as PDF button
    Then User should be able to see General terms fields and corresponding information in the Document preview

  @TC-2265
  Scenario: Create New Document- Validate User is able to view General Terms in as pdf for preview/submit tab
    Given User is on the all document screen
    When User will click on Create new document button and redirected to Create new document screen
    Then User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |PB   |
    Then user is able to see corresponding parties
    And User will select parties all required parties
      |PrimeBroker-1 |
      |ANAND BHAWAN|
    And user will click on next button and redirected to edit document screen
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |NEW DOCUMENT              |1                |
      |Initiator         |EDIT APPROVAL WORKFLOW    |2                |
    And user will click on next button and redirected to Enforcement rule tab.
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Immediate        |Schedule           |7     |Hours  |
    And User will click on the next button and reached the Legal term Screen
    And User will enter terms in Legal Terms
      | Legal Terms |
      | Sample test |
    And User will enter general terms details and click next
      |Address|Contact|Notes|
      |1295 Main City, Abu Dhabi|1234567890|Automation Test|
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
    When User will click on preview and submit tab
    And Click general terms tab on preview and submit screen
    Then User should be able to see General terms fields and corresponding information on preview and submit screen

  @TC-2266
  Scenario: Draft Documents-Validate User is able to view General Terms in pdf for preview/submit tab
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Draft|
    And User will select document action
      |Document Action|
      |Edit Documents|
    Then User will click on Edit icon
    And Click on general terms tab on document screen
    Then User will be redirected to general terms tab on document screen
    And User will enter general terms details
      |Address|Contact|Notes|
      |1295 Main City, Abu Dhabi|1234567890|Automation Test|
    And Click on next button on general terms screen
    When User will click on preview and submit tab
    And Click on view as PDF button
    Then User should be able to see General terms fields and corresponding information in the Document preview

  @TC-2268
  Scenario: Validate Funds format visible in Document preview
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Draft|
    And User will select document action
      |Document Action|
      |Edit Documents|
    And User set the filter for Doc type
      |doc type|
      | 4 Way |
    Then User will click on Edit icon
    And User will be able to add funds for Client 1 if not added
      |Funds|
      |3243575 CANADA INC.|
    And User will be able to add funds for Client 2 if not added
      |Funds|
      |ANAND BHAWAN|
    And User will click on Save As Draft and search document version ID
    And Click on document version ID under document version column
    Then User will scroll to appendix section of PDF and able to see funds









