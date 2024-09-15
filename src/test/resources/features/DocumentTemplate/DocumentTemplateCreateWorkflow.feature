@documenttemplate @DocumentTemplateCreateWorkflow
@document_type=4-way
Feature: Document template create new template workflows

  @TC-1667
  Scenario:Validate Filtered item list for Doc type dropdown
    Given User will go to Document template screen
    And User will click on create new template button and get redirected to create new document template screen
    Then user will enter template name organisation Name
      |Template Name|Organisation Name|
      |Autotest     |OSTTRA           |
    And user will be able to see the filtered list for doctype
      |Doc Type |
      |4 Way   |
      |DN      |

  @TC-1668
  Scenario:Validate case sensitivity for Doc type dropdown
    Given User will go to Document template screen
    And User will click on create new template button and get redirected to create new document template screen
    Then user will enter template name organisation Name
      |Template Name|Organisation Name|
      |Autotest     |OSTTRA           |
    And user will be able to see doctype for different case sensitive doctypename
      |Doc Type |
      |4     |
      |4 W   |
      |d     |
      |D     |
      |Dn    |
      |4 wAy |
      |43rsf |

  @TC-1760
  Scenario: validate create new template functionality for Doc type DN
    Given User will go to Document template screen
    And User will click on create new template button and get redirected to create new document template screen
    Then user will enter template name organisation name and Doctype
      |Template Name|Organisation Name|Doc Type |
      |Autotest     |OSTTRA           |DN     |
    And user will click on next button and redirected Update screen of Template screen
    And user will able to see Document Template information and Approval Workflow tab Enforcement Rules tab Legal Terms tab Discard  button Save as Draft button Next button

  @TC-1761
  Scenario: Validate approval workflow functionality for Doctype DN
    Given User will go to Document template screen
    And User will click on create new template button and get redirected to create new document template screen
    Then user will enter template name organisation name and Doctype
      |Template Name|Organisation Name|Doc Type |
      |Autotest     |OSTTRA           |DN     |
    And user will click on next button and redirected Update screen of Template screen
    And user is able to see approval workflow tab and their respective information
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |New Document              |1                |
      |Initiator         |Edit Approval Workflow    |1                |
    And user will click on next button and redirected to Enforcement rule tab


  @TC-1762
  Scenario: Validate Enforcement rule for Doctype DN
    Given User will go to Document template screen
    And User will click on create new template button and get redirected to create new document template screen
    Then user will enter template name organisation name and Doctype
      |Template Name|Organisation Name|Doc Type |
      |Autotest     |OSTTRA           |DN     |
    And user will click on next button and redirected Update screen of Template screen
    And user is able to see approval workflow tab and their respective information
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |New Document              |2                |
      |Initiator         |Edit Approval Workflow    |1                |
    And user will click on next button and redirected to Enforcement rule tab
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment      |value |Duration |
      |Immediate          |Schedule        |1     |hour  |
    And User will click on the next button and reached the Legal term Screen

  @TC-1763
  Scenario: Validate Legal term functionality for Doctype DN
    Given User will go to Document template screen
    And User will click on create new template button and get redirected to create new document template screen
    Then user will enter template name organisation name and Doctype
      |Template Name|Organisation Name|Doc Type |
      |Autotest     |OSTTRA           |DN     |
    And user will click on next button and redirected Update screen of Template screen
    And user is able to see approval workflow tab and their respective information
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |New Document              |1                |
      |Initiator         |Edit Approval Workflow    |2                |
    And user will click on next button and redirected to Enforcement rule tab
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment      |value |Duration |
      |Immediate          |Schedule        |1     |hour  |
    And User will click on the next button and reached the Legal term Screen.
    And user will be able to see no.of connected user and CK editor
    And User will click on the CK editor and type text into document content
      |Document content|
      | testing     |
    And User will click on Submit button and redirect to Document template listing screen

  @TC-196
  Scenario: Validate approval workflow functionality for Doctype 4 way
    Given User will go to Document template screen
    And User will click on create new template button and get redirected to create new document template screen
    Then user will enter template name organisation name and Doctype
      |Template Name|Organisation Name|Doc Type |
      |Autotest     |OSTTRA           |4 Way     |
    And user will click on next button and redirected Update screen of Template screen
    And user is able to see approval workflow tab and their respective information
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |New Document              |1                |
      |Initiator         |Edit Approval Workflow    |1                |
    And user will click on next button and redirected to Enforcement rule tab


  @TC-197
  Scenario: Validate Enforcement rule for Doctype 4 Way
    Given User will go to Document template screen
    And User will click on create new template button and get redirected to create new document template screen
    Then user will enter template name organisation name and Doctype
      |Template Name|Organisation Name|Doc Type |
      |Autotest     |OSTTRA           |4 Way     |
    And user will click on next button and redirected Update screen of Template screen
    And user is able to see approval workflow tab and their respective information
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |New Document              |2                |
      |Initiator         |Edit Approval Workflow    |1                |
    And user will click on next button and redirected to Enforcement rule tab
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment      |value |Duration |
      |Immediate          |Schedule        |1     |hour  |
    And User will click on the next button and reached the Legal term Screen

  @TC-198
  Scenario: Validate Legal term functionality for Doctype DN
    Given User will go to Document template screen
    And User will click on create new template button and get redirected to create new document template screen
    Then user will enter template name organisation name and Doctype
      |Template Name|Organisation Name|Doc Type |
      |Autotest     |OSTTRA           |4 Way     |
    And user will click on next button and redirected Update screen of Template screen
    And user is able to see approval workflow tab and their respective information
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |New Document              |1                |
      |Initiator         |Edit Approval Workflow    |2                |
    And user will click on next button and redirected to Enforcement rule tab
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment      |value |Duration |
      |Immediate          |Schedule        |1     |hour  |
    And User will click on the next button and reached the Legal term Screen.
    And user will be able to see no.of connected user and CK editor
    And User will click on the CK editor and type text into document content
      |Document content|
      | testing     |
    And User will click on Submit button and redirect to Document template listing screen


