@smoke
@dmsphase2



  Feature: User should be able to add general terms based on selected participants

    @TC-2109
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

    @TC-2198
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

    @TC-2110
    Scenario: Verify that elements of General Tab is visible to the User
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
      And User will Click on General term tab and Redirected to General term tab
      Then User is able to see Static information and all the fields and Dropdown under ContactSpecified offices

  @TC-2111
  Scenario: Verify the Specified Offices field of General Tab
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
      And User will Click on General term tab and Redirected to General term tab
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      Then User will Click on Specified Officies Dropdown and Select some offices


    @TC-2200
    Scenario: Verify the participating parties for General Tab visible to the User for Doc type DN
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
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices

  @TC-2201
    Scenario: Verify the participating parties for General Tab visible to the User for Doc type 4 Way
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices

  @TC-2202
    Scenario: Verify the Address field character limit of General Tab
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      Then User will Enter input in Address field and Check field accept maximum 100 Character only

      @TC-2203
      Scenario: Verify the Contact field character limit of General Tab
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      Then User will Enter input in Contact field and Check field accept maximum 100 Character only

        @TC-2204
    Scenario: Verify the data item for Relationships dropdown of General Tab
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      Then User will click on relationship dropdown and able to below relationships
        |RelationShip Item|
        |NA               |
        |Acting through   |
        |Operating through|


     @TC-2205
     Scenario: Verify the Notes field character limit of General Tab
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      Then User will Enter input in Notes field and Check field accept maximum 1000 Character only

    @TC-2269
    Scenario: Verify the next button functionality on General terms Tab
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      And User will Enter data in the Field
        |Address|Contact|Notes|
        |new york|9875266666|Testing Automation|
      Then User will Click on Next Button and redirected to Auth Scope Screen Successfully

  @TC-2270
  Scenario: Verify the Back button functionality on General terms Tab
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      And User will Enter data in the Field
        |Address|Contact|Notes|
        |new york|9875266666|Testing Automation|
      Then User will click the Back button, confirm the popup by clicking Yes, and then be redirected to the Legal Term tab

  @TC-2271
    Scenario: Verify the Cancel button functionality on General terms Tab
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      And User will Enter data in the Field
        |Address|Contact|Notes|
        |new york|9875266666|Testing Automation|
      Then User will click the Cancel button, confirm the popup by clicking Yes, and then be redirected to the All Document Screen

    @TC-2272
    Scenario: Verify the pop-up is visible when changing tabs without saving General terms Tab
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      And User will Enter data in the Field
        |Address|Contact|Notes|
        |new york|9875266666|Testing Automation|
      Then User is able to see confirmation popup, switching tabs without saving change, need to click on 'Yes' to proceed with redirection

    @TC-2273
    Scenario: Verify the Reset current changes button functionality on General terms Tab
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      Then User will do some Changes and click on Reset Current Changes button to Reset Current ChangesSuccessfully
        |Address|Contact|Notes|
        |new york|9875266666|Testing Automation|

    @TC-2274
    Scenario: Verify the Save as Draft button functionality on General terms Tab
      Given User is on Document Page
      When User will click on +Create new document button and redirected to Create new document screen
      And User will Enter input for Document type
        |Doc Type |
        |4 Way   |
      And User will Enter input for Acting As
        |Acting AS |
        |PB   |
      Then User is able to see Selected Parties and filters according to DocType
      And User will select parties all required parties
        |PrimeBroker-1 |
        |Osttra |
      And User will select document template from document template dropdown
        |Document template |
        |template_test      |
      And user will click on next button and redirected to edit document screen
      Then User will able to see General term Along with all the other tabs
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      And User will Enter data in the Field
        |Address|Contact|Notes|
        |new york|9875266666|Testing Automation|
      Then User will Click on the save as Draft Button and able to see success message


    Scenario: Testing Newlly Created Method
      Given User is on Document Page
      Then User will click on Edit Button and Redirected to Edit Document Screen
      And User will Click on General term tab and Redirected to General term tab
      Then User will able to see Document version information section with all respective information
#      And User is able to see Static information and all the fields and Dropdown under ContactSpecified offices
      And Testing Method
        |Address|Contact|Notes|
        |new york|9875266666|Testing Automation|


