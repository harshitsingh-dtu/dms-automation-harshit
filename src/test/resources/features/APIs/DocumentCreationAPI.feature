@Document @document_type=4-way
@API
Feature: Create Document via API & delete it

@TC-API
Scenario: User creates an enforced document
    When User creates a document through API
    |Payload path|
    |src/test/java/resources/DocCreationPost.json|
    And User deletes the document created through API
#    Given User rights data into the file
#    |TC ID|
#    |TC-API  |

