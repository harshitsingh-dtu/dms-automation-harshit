@smoke
@dmsphase2
@document_type=3-way
Feature: Changes on Bulk Request changes screen to incorporate New Doc Type

@TC-1903
  Scenario: Validating Doctype columns and others element is visible or not on bulk request screen
    Given User is able to reach the Bulk Request Batch screen
    Then User will able to see all the information, filters and columns

@TC-1904
  Scenario: Validating Verify the data item for the Document action filter
    Given User is able to reach the Bulk Request Batch screen
    Then User will able to see all the information, filters and columns
    And User will click on Document Action filter and be able to see all the data items inside the filter
      |Document Action Items|
      |Remove Currency      |
      |Remove Products|
      |Edit Limit|
      |Terminate Document|
      |Bulk Approve|
      |Bulk Reject|

  @TC-1905
  Scenario: Validating the functionality of Document Initiator filter
    Given User is able to reach the Bulk Request Batch screen
    Then User will able to see all the information, filters and columns
    And User can click on the Document Initiator filter, select an item, and view the results for the chosen Document Initiator
      |Document Initiator|
      |ATLANTIC    |

    @TC-1906
  Scenario: Validating the functionality of Document Action filter
    Given User is able to reach the Bulk Request Batch screen
    Then User will able to see all the information, filters and columns
    And User can click on the Document Action filter, select an item, and view the results for the chosen Document Action
      |Document Action|
      |Remove Currency |

    @TC-1907
  Scenario: Validating Verify the data item for the Batch Status filter
    Given User is able to reach the Bulk Request Batch screen
    Then User will able to see all the information, filters and columns
    And User will click on View detail button and redirected to Batch details Screen
    And Users will click on the Batch Status filter and be able to see all the data items inside the filter
      |Bulk Status    |
      |processed      |
      |Failed         |
      |In-process     |
      |Not-processed  |
      |Submitted      |
      |draft          |


