@smoke
@document_type=3-way
@half1
Feature: Validation Query Builder changes as per Doc type level

  @TC-1910
#  // field and value should be same for both Steps (for all cases)
  Scenario:Verify User is able to Create Query block using DN doc type
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    And user clicks on the Add Edit query button, the query drawer will open
    When user enter the query name on the query drawer screen
      |query name|
      |auto_test___|
    And User click on Add query block then Select Field dropdown is visible
    Then user select the field, the operator and value dropdown will become visible
      |field|
      |Document Type|
    And User will select operator and value
      |operator|value|
      |= |4 Way|
    Then User clicks on Apply, and reach the all documents listing screen
    And User will able to see Selected field and Value for Respective field
      |field|value|
      |Document Type|4 Way|

    @TC-1911
  Scenario: Validate item list for value dropdown when document type query block is created
    Given User is on the all document screen
    And user clicks on the Add Edit query button, the query drawer will open
    When user enter the query name on the query drawer screen
      |query name|
      |auto_test___|
    And User click on Add query block then Select Field dropdown is visible
    Then user select the field, the operator and value dropdown will become visible
      |field|
      |Document Type|
    And User will select operator
      |operator|
      |= |
    And User will Click on Value Dropdown and able to see List of Value when Selected field is Document type
      |Doc Type |
      |4 Way   |
      |DN      |

      @TC-1912
#  // field and value should be same for all Steps
  Scenario: Verify User is able to Create Query block using EB-1 LEI ID field
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |EB-1 LEI ID|
    And user clicks on the Add Edit query button, the query drawer will open
    When user enter the query name on the query drawer screen
      |query name|
      |auto_test|
    And User click on Add query block then Select Field dropdown is visible
    Then user select the field, the operator and value dropdown will become visible
      |field|
      |EB-1 LEI ID |
    And User will select operator and value
      |operator|value|
      |= |9845006A08EE0WIEA992 |
    Then User clicks on Apply, and reach the all documents listing screen
    And User will able to see Selected field and Value for Respective field
      |field|value|
      |EB-1 LEI ID |9845006A08EE0WIEA992 |

      @TC-1913
    #  // field and value should be same for all Steps
  Scenario: Verify User is able to Create Query block using EB-1 LEI Name field
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |EB-1 LEI Name|
    And user clicks on the Add Edit query button, the query drawer will open
    When user enter the query name on the query drawer screen
      |query name|
      |auto_test|
    And User click on Add query block then Select Field dropdown is visible
    Then user select the field, the operator and value dropdown will become visible
      |field|
      |EB-1 LEI Name |
    And User will select operator and value
      |operator|value|
      |= |ANAND BHAWAN |
    Then User clicks on Apply, and reach the all documents listing screen
    And User will able to see Selected field and Value for Respective field
      |field|value|
      |EB-1 LEI Name |ANAND BHAWAN |


        @TC-1914Duplicate
    #  // value should be same for all Steps
  Scenario: Verify User is able to Create Query block using Document ID field to filter all DN doc type documents
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    And user clicks on the Add Edit query button, the query drawer will open
    When user enter the query name on the query drawer screen
      |query name|
      |auto_test|
    And User click on Add query block then Select Field dropdown is visible
    Then user select the field, the operator and value input field will become visible
      |field|
      |Document ID |
    And User will select operator and Enter value
      |operator|value|
      |LIKE |DN |
    Then User clicks on Apply, and reach the all documents listing screen
    And User will able to see Selected field and Value for Respective field
      |field|value|
      |Document Type |DN |


   @TC-1915
     #  // value should be same for all Steps
  Scenario: Verify User is able to Create Query block using Document version ID field to filter all DN doc type documents
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Document Type|
    And user clicks on the Add Edit query button, the query drawer will open
    When user enter the query name on the query drawer screen
      |query name|
      |auto_test|
    And User click on Add query block then Select Field dropdown is visible
    Then user select the field, the operator and value input field will become visible
      |field|
      |Document Version ID |
    And User will select operator and Enter value
      |operator|value|
      |LIKE |DN |
    Then User clicks on Apply, and reach the all documents listing screen
    And User will able to see Selected field and Value for Respective field
      |field|value|
      |Document Type |DN |

  @TC-1937
  Scenario: Validate user is able to select EB LEI ID filters from the column selection
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |EB-1 LEI ID   |

@TC-1938
  Scenario: Validate user is able to select both org type EB filters from the column selection
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |EB-1 LEI ID   |
      |EB-1 LEI Name|

@TC-1939
Scenario: Validate the data for doc type 4 way with both org type EB filters from the column selection
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |EB-1 LEI ID   |
      |EB-1 LEI Name|
      |Document Type     |
    And User will select LEI's for EB-1 LEI ID filter
      |EB-1 LEI ID               |
      |9845006A08EE0WIEA992      |
    And User will select LEI's Name for EB-1 LEI Name filter
      |EB LEI Name            |
      |1355 STORM PARKWAY LLC |
    Then User will Select doctype 4 Way and able to see No record found message on all Document Screen Because EB does't exist for 4 Way
      |Doc type|
      |4 way   |

@TC-1940Duplicate
  Scenario: Validate the data for doc type DN with both org type EB filters from the column selection
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |EB-1 LEI ID  |
      |EB-1 LEI Name|
      |Document Type     |
    And User will select LEI's for EB-1 LEI ID filter
      |EB-1 LEI ID               |
      |213800327M9B4D9S1553      |
    And User will select LEI's Name for EB-1 LEI Name filter
      |EB LEI Name|
      |ANAND BHAWAN           |
    Then User will Select doctype DN and able to see correspondence result on all document Screen
      |Doc type|field|value|
      |DN      |Document Type|DN|

@TC-1942
  Scenario: Validate if Participants filter(column selection) is displaying unique values
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Client-1 LEI ID  |
      |EB-1 LEI ID  |
    And user will select LEI's for for Client-1 LEI ID filter
      |Client-1 LEI ID |
      |9845008BSEED6B1A9984|
    Then User will able to see Correspondence result for selected LEI's
      |field|value|
      |Client-1 LEI ID|9845008BSEED6B1A9984|

@TC-1943
#  Selected value for initiator filter and value for check result Should be same
  Scenario: Validate if initiator filter (column selection) is displaying unique values
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Initiator |
    And user will select value for Initiator filter
      |Initiator |
      |OSTTRA - PB|
    Then User will able to see Correspondence result for selected LEI's
      |field|value|
      |Initiator|OSTTRA - PB|