@smoke
@dmsphase2
@document_type=3-way
Feature: Validate Create New Document functionality for Doc type - DN


  @TC-1702
  Scenario: Validate Filtered item list for Document type Dropdown
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    Then User will click and enter the document type and be able to see the filtered item list
      |Doc Type |
      |4 Way   |
      |DN      |

    @TC-1704
    Scenario: Validate Filtered item list for Acting as dropdown when doc type is 4 way
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      Then user will enter input for Acting As and able to see filtered item list when Doc type is 4 way
        |Acting AS |
        |PB   |
        |Client      |

    @TC-1705
    Scenario: Validate Filtered item list for Acting as dropdown when doc type is DN
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |DN   |
      Then user will enter input for Acting As and able to see filtered item list when Doc type is DN
        |Acting AS |
        |PB   |
        |Client |
        |EB   |

    @TC-1706
    Scenario: Validate select parties section when Doctype is DN
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |DN   |
      And User will Enter input for Acting As
        |Acting AS |
        |EB   |
      Then User is able to see Selected Parties and filters according to DocType

  @TC-1709
  Scenario: Validate document template preview when Doctype is DN
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
    Then User is able to see Selected Parties and filters according to DocType
    And User will select parties all required parties
    |PrimeBroker-1 |
    |Osttra |
    And User will select document template from document template dropdown
    |Document template |
    |template_test      |
    And User will able to see Template preview for Approval workflow Enforcement rules and legal terms with there respective data

  @TC-1713 #Update test data for 'User will select all required parties,' ensuring a unique combination that has not been used before to create a document.
  Scenario: Validate document version information when Doctype is DN
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen.
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As.
      |Acting AS |
      |EB   |
    Then User is able to see Selected Parties and filters according to DocType
    And User will select parties all required parties
      |PrimeBroker-1 |
      |Osttra |
    And User will select document template from document template dropdown
      |Document template |
      |template_test      |
    And User will able to see Template preview for Approval workflow Enforcement rules and legal terms with there respective data
    And user will click on next button and redirected to edit document screen
    And User will able to see Document version information section with all respective information

  @TC-1733 #Update test data for 'User will select all required parties,' ensuring a unique combination that has not been used before to create a document.
  Scenario: Validate the Auth Scope Element when Doctype is DN
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type.
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
    Then User is able to see Selected Parties and filters according to DocType
    And User will select parties all required parties
      |PrimeBroker-1 |
      |Osttra |
    And User will select document template from document template dropdown
      |Document template |
      |template_test      |
    And User will able to see Template preview for Approval workflow Enforcement rules and legal terms with there respective data
    And user will click on next button and redirected to edit document screen
    And User will click on Auth Scope tab and redirected to Auth Scope screen
    And User will be able to See all the Information, filters, buttons and required popupwindow

  @TC-1750
  Scenario: Validate the Limit Scope Element when Doctype is DN
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
    Then User is able to see Selected Parties and filters according to DocType
    And User will select parties all required parties
      |PrimeBroker-1 |
      |Osttra |
    And User will select document template from document template dropdown.
      |Document template |
      |template_test      |
    And User will able to see Template preview for Approval workflow Enforcement rules and legal terms with there respective data
    And user will click on next button and redirected to edit document screen
    And User will click on limit Scope tab and redirected to limit Scope screen
    And User will be able to See all the Information like all dropdowns and buttons

   @TC-1598
  Scenario: Validate the approval workflow
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
    Then User is able to see Selected Parties and filters according to DocType
    And User will select parties all required parties.
      |PrimeBroker-1 |
      |osttra |
    And User will select document template from document template dropdown
      |Document template |
      |template_test      |
    And User will able to see Template preview for Approval workflow Enforcement rules and legal terms with there respective data
    And user will click on next button and redirected to edit document screen
    And user is able to see approval workflow tab and their respective information
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |NEW DOCUMENT              |1                |
      |Initiator         |EDIT APPROVAL WORKFLOW    |1                |
    And user will click on next button and redirected to Enforcement rule tab.

   @TC-2140
  Scenario: Validate the Enforcement Rules
    Given User is on Document Page
    When User will click on +Create new document button and redirected to Create new document screen
    And User will Enter input for Document type
      |Doc Type |
      |DN   |
    And User will Enter input for Acting As
      |Acting AS |
      |EB   |
    Then User is able to see Selected Parties and filters according to DocType
    And User will select parties all required parties
      |PrimeBroker-1 |
      |Osttra |
    And User will select document template from document template dropdown
      |Document template |
      |template_test      |
    And user will click on next button and redirected to edit document screen.
    And user is able to see approval workflow tab and their respective information
    And User will Drag participants and arrange them in approval sequence correspondence to their document action
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |NEW DOCUMENT              |1                |
      |Initiator         |EDIT APPROVAL WORKFLOW    |2                |
    And user will click on next button and redirected to Enforcement rule tab.
    And User will select Enforcement rule for new document for amendment and for termination
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Schedule        |Schedule           |1     |hour  |
    And User will click on the next button and reached the Legal term Screen



