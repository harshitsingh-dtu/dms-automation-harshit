@smoke
@dmsphase2



  Feature: User should be able to add general terms based on selected participants

    Scenario: Verify that General Tab is visible to the User, While Creating Documents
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
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs


    Scenario: Validate Static information when navigated to General Tab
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
      And user will click on next button and redirected to edit document screen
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
      And user will be able to see no.of connected user and CK editor
      And User will click on the CK editor and type text into document content
        |Document content|
        | testing     |
      And User will click on the next button and reached the General term Screen
      Then User is able to see all the Static information for all the tabs

      
