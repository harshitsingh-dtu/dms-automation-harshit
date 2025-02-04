@DF_to_DocCreation @document_type=DN
@API @Global_MRs
Feature: Create Document via API

@DocumentFrameworkCreation
Scenario: User creates a DN DocumentFramework and approves it
    Given User is on Document Framework Page
    Then User creates a document framework through API
        |Payload path|
        |src/test/java/resources/DF_Creation_BullionTrade.json|
    Then User adds immediate enforcement rules via API for DN Document or Document Framework
    Then User adds General Terms via API for DN Document Framework
    Then User adds LimitScope via API for Document or Document Framework
    And user will select Column Values on Document Framework screen
        |Column Name   |value                |
        |PB Name       |Osttra               |
        |EB Name       |CITIGROUP INC.       |
    Then User clicks on edit icon
    And User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    And user will select Column Values on Document Framework screen
        |Column Name   |value                |
        |PB Name       |Osttra               |
        |EB Name       |CITIGROUP INC.       |
    Then User validates the Document Framework status as approved

@DraftDocument
Scenario: User creates a draft document from DocumentFramework
    When User creates a document through API
    |Payload path|
    |src/test/java/resources/DocCreationPost.json|
#    And User deletes the document created through API
#    Given User rights data into the file
#    |TC ID|
#    |TC-API  |

@DocumentFrameworkCreation
Scenario: User creates a DN DocumentFramework and approves it
    Given User is on Document Framework Page
    Then User creates a document framework through API
        |Payload path|
        |src/test/java/resources/DF_Creation_MR.json|
    Then User adds immediate enforcement rules via API for DN Document or Document Framework
    Then User adds General Terms via API for DN Document Framework
    Then User adds LimitScope via API for Document or Document Framework
    And user will select Column Values on Document Framework screen
        |Column Name   |value                |
        |PB Name       |Osttra               |
        |EB Name       |3G Fund, L.P.        |
    Then User clicks on edit icon
    And User clicks on Preview & Submit tab
    Then User Final Preview & Submit the Document
    And user will select Column Values on Document Framework screen
        |Column Name   |value                |
        |PB Name       |Osttra               |
        |EB Name       |3G Fund, L.P.        |
    Then User validates the Document Framework status as approved

@DraftDocument
Scenario: User creates a draft document from DocumentFramework
    When User creates a document through API
        |Payload path|
        |src/test/java/resources/DocCreationDN_MR.json|
#    And User deletes the document created through API
#    Given User rights data into the file
#    |TC ID|
#    |TC-API  |

@DraftDF
Scenario: Validating General Terms date in DF
    Given User is on Document Framework Page
    And Click on create New Document Framework button
    And validate the document type value as DN
    Then User select acting as
        | Acting As |
        | PB        |
    And User select the LEIs
        |PB Name       |Osttra          |
        |EB Name       |ABC ARBITRAGE   |
    Then User clicks on Next button
    Then User clicks on Cancel button