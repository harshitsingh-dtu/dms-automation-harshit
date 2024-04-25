@smoke

Feature: DMS-2023 As a User I should be able to view/Edit general terms in a document

  @TC-2206
  Scenario: Validate General Tab is saved, after moving to next tab
    Given User is on the all document screen
    When User will click on +Create new document button and redirected to Create new document screen
    Then User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
    Then user is able to see corresponding parties
    And User will select parties all required parties
      |PrimeBroker-1 |
      |JPMORGAN CHASE & CO.|
    And User will select document template from document template dropdown
      |Document template |
      |template_test     |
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
    And User will enter general terms details
      |Address|Contact|Notes|
      |1295 Main City, Abu Dhabi|1234567890|Automation Test|
    Then User will click on next button and again click on general terms tab and verify that filled in details should be visible

  @TC-2207 #Data Dependent
  Scenario: Validate General Tab is visible in Document preview
    Given User is on the all document screen
    When Search for document version ID
      |document version ID|
      |DN-837453-A-001|
    And Click on document version ID under document version column
    Then User should be able to see General terms fields and corresponding information in the Document preview

  @TC-2208 #Need to ask about last step of this TC in QTest
  Scenario: Validate User is able to edit General Terms for Draft Documents and New Document document action
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Draft|
    And User will select document action
      |Document Action|
      |New Document|
    And User will search document version ID
    And Clicks on Edit icon
    Then User will go on general terms tab and make changes
    And Clicks on Save As Draft button

  @TC-2209
  Scenario: Validate User is NOT able to edit General Terms for Single Edit Document Actions(expect Edit Documents)
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Enforced|
    And User will search document version ID
    And Clicks on Edit icon
    Then User will select Action Type
    And Clicks on submit button
    Then General terms tab should be disabled

  @TC-2260 #Data Dependent
  Scenario: Validate User is able to view General Terms in preview/submit tab for Enforced Documents
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Enforced|
    And Search for document version ID
      |document version ID|
      |DN-912303-A-001|
    And Clicks on Edit icon
    Then User will select Action Type
    And Clicks on submit button
    Then User will go to preview and submit tab
    And Click on general terms tab in preview and submit
    Then Details regarding general terms tab should be visible

  @TC-2261
  Scenario: Validate User is able to edit General Terms for Enforced Documents
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Enforced|
    And User will search document version ID
    And Clicks on Edit icon
    Then User will select Action type as Edit documents
      |Action type|
      |Edit Documents|
    And Clicks on submit button
    Then User will go on general terms tab and make changes
    And Clicks on Save As Draft button

  @TC-2277
  Scenario: Validate User is able to edit General Terms for Draft Documents and Edit Documents document action
    Given User is on the all document screen
    When User set the filter on document screen
      |filter|
      |Draft|
    And User will select document action
      |Document Action|
      |Edit Documents|
    And User will search document version ID
    And Clicks on Edit icon
    Then User will go on general terms tab and make changes
    And Clicks on Save As Draft button

