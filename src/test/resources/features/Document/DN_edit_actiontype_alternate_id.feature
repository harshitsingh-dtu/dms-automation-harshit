@alternate_id  @Regression
Feature: User validates the edit alternate id action type
  @US=DMGS-8954

  Scenario: User creates an enforced DN for below testcase
    Given User resets DN document
      | docTypeId   | 2bf00cd5-9056-41a1-a44d-5eb7a555010d |
      | pbLeiId     | 213800LBQA1Y9L22JB70                 |
      | ebLeiId     | 254900SLCV8KI86BHL86                 |
      | clientLeiId | 6SHGI4ZSSLCXXQSBB395                 |
    Given User will go to Document screen
    Then User clicks on Create New Document
    Then User select document type,acting as
      | Document Type | Acting As |
      | DN            | PB        |
    And User select the LEIs
      |Prime Broker 1   | BARCLAYS PLC  |
      |EB 1             |OSTTRA INDIA SERVICES PRIVATE LIMITED|
      |Client-1 Legal Entity Name         |CITIGROUP INC.  |
    Then User clicks on Next button
    And User is able to see approval workflow tab
    Then User clicks on Auth Scope Tab
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Volatility | Volatility Swap |
    And User clicks on Add Auth Line
    Then User enables all Auth Lines
    Then User clicks on Next button
    Then User enable the Limit line and validate the same
    Then User clicks on limit line edit icon and enters value
      |99999999|
    Then User clicks on Next button
    Then User validates the message
      |Limit scope updated successfully|
    Then User Final Preview & Submit the Document
    Then Users click on Commit button on the following functionality is not supported pop-up
    Then User validates the Document approved message
      |Document is Approved|
    Then User waits for some time, refreshes the page and validates the status

  Scenario: Verify push notification is enabled or not . If not enabled then enable it.
    Given User navigates to the organisation screen
    Then User validates DN Push Notification button on Organisation Screen
    Then User searches the Organisation
      |search_orgname |
      | BARCLAYS PLC  |
    And User click toggle button for DN Push Notification to enable

 @TC-2853 @TC-2854 @TC-2855 @TC-2856 @TC-2848 @TC-2849
  Scenario: User validates the edit alternate  id should be visible for edit enforced DN doc type and user can update it
   Given User will go to Document screen
   And user will select Column Values on Document listing screen
     | Column Name            | value                                 |
     | PB-1 Legal Entity Name | BARCLAYS PLC                         |
     | EB-1 Legal Entity Name | OSTTRA INDIA SERVICES PRIVATE LIMITED|
     | Client-1 Legal Entity Name| CITIGROUP INC.                       |
     | Document Status        | Enforced                              |
   Then User clicks on edit icon
   And User will select acting as LEIs for edit
     | Acting as            |
     | BARCLAYS PLC |
  And User select Action type in the edit pop up screen
  | action type   |
  | Edit Alternate ID |
  And click on the submit button on the edit pop up screen
  Then User enters dynamic alternate IDs for Client and EB
  And User click on the Save button for edit alternate id
  Then User waits for 2 seconds
  Then User validates the Document approved message
      | Alternate IDs updated successfully |

    @TC-2857
  Scenario: User validates the edit alternate  id should not  be visible for edit  4way  doc
      Given User will go to Document screen
      And user will select Column Values on Document listing screen
        |Column Name                 |value                |
        |PB-1 Legal Entity Name       |BARCLAYS PLC |
        |Client-1 legal entity name    |OSTTRA INDIA SERVICES PRIVATE LIMITED |
        |PB-2 legal entity Name        |CITIC Capital China Partners III, L.P.      |
        |Client-2 legal entity name    |CITIC Capital China Partners III, L.P.      |
        | Document Status              | Enforced            |
      Then User clicks on edit icon
      And User will select acting as LEIs for edit
        | Acting as            |
        | BARCLAYS PLC |
      And User will type into action type for edit
        | Action type |
        | Edit Alternate ID   |
      And Validate No options should be displayed

  Scenario: validate that edit alternate  id option is visible for In-approval DN
    Given User will go to Document screen
    And user will select Column Values on Document listing screen
      | Column Name                | value                                 |
      | PB-1 Legal Entity Name    | BARCLAYS PLC |
      | EB-1 Legal Entity Name     | Enbridge Pipelines (Ozark) L.L.C.     |
      | Client-1 legal entity Name | CITIGROUP INC.                      |
      | Document Status        | In-approval                              |
    Then User clicks on edit icon
    And User will select acting as LEIs for edit
      | Acting as            |
      | BARCLAYS PLC |
    And User select Action type in the edit pop up screen
      | action type   |
      | Edit Alternate ID |
    And click on the submit button on the edit pop up screen
    Then  User enters dynamic alternate IDs for Client and EB
    And User click on the Save button for edit alternate id
    Then User validates the Document approved message
      | Alternate IDs updated successfully |


