@API_DocumentCreation @document_type=DN
@API @Global_MRs
Feature: Create Document via API

@TC-API
Scenario: User creates a draft document
    When User creates a document through API
    |Payload path|
    |src/test/java/resources/DocCreationPost.json|
#    And User deletes the document created through API
#    Given User rights data into the file
#    |TC ID|
#    |TC-API  |

