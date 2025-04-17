@Regression @US=3162
@singleedit

Feature: Validating workflow for Single Edit Documents

  @TC=1726 @TC=1598 @TC=2140 @TC=1749 @TC=1712
  Scenario: Verify if edit action is enabled for documents
    Given User is on the all document screen
    And User will search for column, selects it if not already selected and validates the same on Document listing screen
      | Column Name    |
      | PB-1 Legal Entity Name  |
      | Client-1 Legal Entity Name   |
      | EB-1 Legal Entity Name     |
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA               |
      |EB-1 Legal Entity Name        |CITIGROUP INC.       |
      |Client-1 Legal Entity Name    |CITIGROUP INC.       |
    Then User clicks on edit icon
    Then User validates the document version ID on Edit screen
      |Document Version ID|
      | DN-|
    Then User validates document type on Edit screen
      |Document Type|
      | DN|
    Then User validates allowed currency on edit screen
      |Document Type|
      | BULLION, FX|
    Then User validates the PB,EB and Client on edit screen
      |PB     |EB           |Client|
      |OSTTRA|CITIGROUP INC.|CITIGROUP INC.|
    Then User validates the tabs on edit screen
#    Then User performs approval workflow for the Single edit document and submit
    Then User clicks on Next button
    Then User validates the enforcement screen
    Then User clicks on Next button
    Then User validates Document terms screen
    Then User clicks on Limit Scope
    And User will be able to See all the Information like all dropdowns and buttons

  @TC=6897 @TC=6898
  Scenario: Verify the enforcement screen functionality for a draft DN
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA               |
      |EB-1 Legal Entity Name        |3G Fund, L.P.        |
      |Client-1 Legal Entity Name    |3G Fund, L.P.        |
    Then User clicks on edit icon
    Then User clicks on Next button
    Then User validates the enforcement screen
    And User validates the enforcement screen is read only
    Then User clicks on Preview & Submit tab
    Then User clicks on Enforcement rule Tab in Preview tab
    And User validates the enforcement data as immediate

  @TC=6925 @TC=6926 @TC=6927 @TC=6928 @TC=6929 @TC=6936
  Scenario: Validate visibility of window period for Auth line
    Given User is on the all document screen
    And user will select Column Values on Document listing screen
      |Column Name                   |value                |
      |PB-1 Legal Entity Name        |OSTTRA               |
      |EB-1 Legal Entity Name        |3G Fund, L.P.        |
      |Client-1 Legal Entity Name    |3G Fund, L.P.        |
    Then User clicks on edit icon
    And User clicks on Auth Scope Tab
    And Validate following field is not displayed
      |Field    |
      |Auth Tenor    |
      |Auth Currencies |
    Then User Add Asset Class, Product Family, Product to the Auth Scope
      | Asset Class | Product Family | Product |
      | FX          | Exotic Options | Double Barrier |
    And User clicks on Add Auth Line
    Then User clicks on the button to enable Auth Line
    And Clicks on ExpandAll button
    Then User validates Window period tab should be visible
      |Window|
      |None   |
      |Yes    |
      |No     |
      |Both   |



#@TC=6819 (choose another combination for enforced document)
#Scenario: Edit enforced Document and validate the scenarios
#  Given User is on the all document screen
#  And User will search for column, selects it if not already selected and validates the same on Document listing screen
#    | Column Name    |
#    | PB-1 Legal Entity Name  |
#    | Client-1 Legal Entity Name   |
#    | EB-1 Legal Entity Name     |
#  And user will select Column Values on Document listing screen
#    |Column Name                   |value                |
#    |PB-1 Legal Entity Name        |OSTTRA               |
#    |EB-1 Legal Entity Name        |CITIGROUP INC.       |
#    |Client-1 Legal Entity Name    |CITIGROUP INC.       |
#  Then User clicks on edit icon
#  Then User will use drag and drop PB1 to approval Seq 1 in DF
#  And Validates that approval workflow is read only
#  And User clicks on Next button
#  And Validate that Enforcement Rule is read only
#  And User clicks on General Terms Tab
#  And User verifies Physically Settled Bullion is displayed
#  And User selects the Physically Settled Bullion checkbox
#  And User clicks on Preview & Submit tab
#  Then User Final Preview & Submit the Document
#  Then User waits for some time, refreshes the page and validates the status
#  Then User clicks on edit icon
#  Then User will Select Acting As to Edit Enforced Document
#    | Acting As |
#    | OSTTRA       |
#  Then User will Select Action Type to Edit Enforced Document
#    |Action Type|
#    |Edit Approval Workflow|
#  Then Validate No Option should be displayed
#  Then User will Select Action Type to Edit Enforced Document
#    |Action Type|
#    |Edit Enforcement Rules|
#  Then Validate No Option should be displayed
