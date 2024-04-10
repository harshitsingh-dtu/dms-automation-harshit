@dmsphase2
@document_type=3-way
@smoke
@DMS-1525
Feature: DMS-1525 Validation of Document Listing screen for Doc type-DN
  Background:
    Given User is on document listing screen

  @TC-1671
  Scenario: Verify Filtered item list for Doc type filter
    When Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
    When User is able to see doc type filter
    Then Verify doc type filters list
    |filters|
    |4 Way|
    |DN  |

  @TC-1672
  Scenario:Validate if Doc type filter value be set as- DN
    When Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
  When User is able to see doc type filter
  Then select DN from doc type filter
    |filters|
    |DN     |
  And Check that only DN doc list is present
    |field| value|
    |Document Type|DN |

  @TC-1673
  Scenario:Validate case sensitivity for Doc type filter
    When Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
    When User is able to see doc type filter
    Then If user enter partialInput user should get Output accordingly
#    change method do while--> list #not possible
      | partialInput | Output |
      | 4            | 4 Way  |
      | 4 W          | 4 Way  |
      | 4 Way        | 4 Way  |
      | 4 way        | 4 Way  |
      | 4 wAY        | 4 Way  |
      | 4 wa         | 4 Way  |
      | D            | DN     |
      | D            | DN     |
      | d            | DN     |
      | DN           | DN     |
      | dn           | DN     |
      | Dn           | DN     |
      | dN           | DN     |

  @TC-1677
  Scenario:validate Document ID search when doc type filter set as DN
    When Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
    |filter|
    |Document Type|
    When User is able to see doc type filter
    And select DN from doc type filter
         |filters|
         |DN     |

    Then Verify Document ID search box and check result


#  @TC-1678 #DB Testing involved
#  Scenario:Validate the displayed data when doc type filter set as DN
#    When
#    Then

  @TC-1679
  Scenario:validate Version ID search when doc type filter set as DN
    When Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
    When User is able to see doc type filter
    And select DN from doc type filter
      |filters|
      |DN     |
    Then Verify Document version ID search box and check the responding result
      |Document Version ID|
      |DN-610881-A-001|

  @TC-1680
  Scenario:validate Document status filter when doc type filter set as DN
    When Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
    When User is able to see doc type filter
    And select DN from doc type filter
      |filters|
      |DN     |
    Then click on Document status filter set document status and check the responding result
  |Document_Status|
  |Enforced       |

  @TC-1682
  Scenario:Validate if DN data is showing when set doc type filter as 4 way
    When Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
    When User is able to see doc type filter
    And select four Way from doc type filter
      |filters|
      |4 Way  |
    Then Search document ID belong to DN
    |document_ID|
    |DN-802648-A|
    And Verify No Record Found msg should be displayed
    And Refresh web page
    And select four Way from doc type filter
      |filters|
      |4 Way  |
    Then Search doc version ID belong to DN
      |Document Version ID|
      |DN-486473-A-001|
    And Verify No Record Found msg should be displayed
    And Refresh web page
    And select four Way from doc type filter
      |filters|
      |4 Way  |
    Then Select Doc status
      |Document_Status|
      |Enforced  |
    And Verify DN doc should not be displayed

  @TC-1683
  Scenario:Validate if 4 way data is showing when set doc type filter as DN
    When Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
    When select DN from doc type filter
      |filters|
      |DN     |
    Then Search doc ID belong to Four Way
      |document ID|
      |4W-836734-A|
    And Verify No Record Found msg should be displayed
    And Refresh web page
    When select DN from doc type filter
      |filters|
      |DN     |
    Then Search doc version ID belong to Four Way
      |Document Version ID|
      |4W-836734-A-001    |
    And Verify No Record Found msg should be displayed
    And Refresh web page
    When select DN from doc type filter
      |filters|
      |DN     |
    Then Select Doc status
      |Document_Status|
      |Enforced       |
    And Verify Four Way doc should not be displayed

  @TC-1684
  Scenario:Validate if able to select EB-1 LEI filter from the column selection
    When Click on the column selection button
    And  Verify columns are visible
    |column|
    |EB-1 LEI ID|
    |EB-1 LEI Name|
    Then select filter and click on apply button verify filter is added on listing screen
    |filter|
    |EB-1 LEI ID|

  @TC-1685
  Scenario:Validate org type EB filters are visible for the column selection
    When Click on the column selection button
    And  Verify columns are visible
      |column|
      |EB-1 LEI ID|
      |EB-1 LEI Name|

  @TC-1686
  Scenario:Validate if able to search using EB-1 LEI filter from the column selection
    When Click on the column selection button
    And  Verify columns are visible
      |filter|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
    Then select filter and click on apply button verify filter is added on listing screen
      |filter|
      |EB-1 LEI ID|
  And Scearch LEI ID using EB-one LEI ID filter Verify result of documents corresponding to that particular LEI would be visible
    |LEI_ID|
    |9845008BSEED6B1A9984|

  @TC-1688
  Scenario:Validate if able to search multiple items using EB-1 LEI filter from the column selection
    When Click on the column selection button
    And  Verify columns are visible
      |column|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
    Then select filter and click on apply button verify filter is added on listing screen
      |filter|
      |EB-1 LEI ID|
    And select max Records per page
    And select multiple LEI ID using EB-one LEI ID filter Verify result of documents corresponding to that particular LEI would be visible
      |LEI ID|
      |9845008BSEED6B1A9984|
      |5493008PI3RG83GCLT79|
      |3358005ZO29OBEBDAK68|
      |894500A7ZY0NO94EBY09|

  @TC-1689
  Scenario:Validate if able to select EB-1 LEI Name filter from the column selection
    When Click on the column selection button
    And  Verify columns are visible
      |column|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
    Then select filter and click on apply button verify filter is added on listing screen
      |filter|
      |EB-1 LEI Name|

  @TC-1690
   Scenario:Validate if able to search multiple items using EB-1 LEI Name filter from the column selection
    When Click on the column selection button
    And  Verify columns are visible
      |column|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
    Then select filter and click on apply button verify filter is added on listing screen
      |filter|
      |EB-1 LEI Name|
    And select LEI Name using EB-one LEI Name filter Verify result of documents corresponding to that particular LEI would be visible
      |LEI Name|
      |Acuitas Group Holdings LLC|
      |3243575 CANADA INC.|
      |ANAND BHAWAN|

  @TC-1691
  Scenario:Validate if able to select both org type EB filters from the column selection
    When Click on the column selection button
    And  Verify columns are visible
      |column|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
    Then select filter and click on apply button verify filter is added on listing screen
      |filter|
      |EB-1 LEI ID|
      |EB-1 LEI Name|

  @TC-1692 @end-to-end
  Scenario:Validate if able to set and search both org type EB filters from the column selection
    When Click on the column selection button
    And  Verify columns are visible
      |column|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
    Then select filter and click on apply button verify filter is added on listing screen
      |filter|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
    And select multiple LEI ID using EB-one LEI ID filter Verify result of documents corresponding to that particular LEI would be visible
      |LEI ID|
      |9845008BSEED6B1A9984|
    And Refresh web page
    And select LEI Name using EB-one LEI Name filter Verify result of documents corresponding to that particular LEI would be visible
      |LEI Name|
      |Acuitas Group Holdings LLC|
    And Refresh web page
    And select LEI Name using EB-one LEI Name filter Verify result of documents corresponding to that particular LEI would be visible
      |LEI Name|
      |Acuitas Group Holdings LLC|
      |3243575 CANADA INC.|
      |ANAND BHAWAN|

  @TC-1693
  Scenario:Validate the data for doc type 4 way with both org type EB filters from the column selection
    When Click on the column selection button
    Then select filter and click on apply button verify filter is added on listing screen
      |filter|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
      |Document Type|
    And select four Way from doc type filter
      |filters|
      |4 Way  |
    And select LEI ID using EB-one LEI ID filter
      |LEI ID|
      |9845008BSEED6B1A9984|
    And Verify No Record Found msg should be displayed
    And Refresh web page
    And select four Way from doc type filter
      |filters|
      |4 Way  |
    And select LEI Name using EB-one LEI Name filter
      |LEI Name|
      |Acuitas Group Holdings LLC|
    And Verify No Record Found msg should be displayed

  @TC-1694
    Scenario:Validate the data for doc type DN with both org type EB filters from the column selection
    When Click on the column selection button
    Then select filter and click on apply button verify filter is added on listing screen
      |filter|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
      |Document Type|
    When select DN from doc type filter
      |filters|
      |DN     |
    And select multiple LEI ID using EB-one LEI ID filter Verify result of documents corresponding to that particular LEI would be visible
      |LEI ID|
      |9845008BSEED6B1A9984|

  @TC-1695
    Scenario:Validate the displayed data for doc type DN with both org type EB filters from the column selection
    When Click on the column selection button
    Then select filter and click on apply button verify filter is added on listing screen
      |filter|
      |EB-1 LEI ID|
      |EB-1 LEI Name|
      |Document Type|
    When select DN from doc type filter
      |filters|
      |DN     |
    And select multiple LEI ID using EB-one LEI ID filter Verify result of documents corresponding to that particular LEI would be visible
      |LEI ID|
      |9845008BSEED6B1A9984|

  @TC-1696
    Scenario:Validate select field dropdown values for Query builder
    When Click on +Add or Edit Query button
    And Click on +Add query block
    Then Click on select field dropdown verify filters are present
    |filters      |
    |EB-1 LEI ID  |
    |EB-1 LEI Name|

  @TC-1697
  Scenario:Create Query block using DN doc type
    When Click on +Add or Edit Query button
    And Enter Query name
      |Query name|
      |Test|
    And Click on +Add query block
    Then Click on select field and select filter from dropdown
      |filter       |
      |Document Type|
    And Select Operator
      |Operator|
      |   =    |
    And Select value on query block
      |value|
      | DN  |
    And Click on Save & Apply

  @TC-1699
  Scenario:Validate item list for value dropdown when document type query block is created
    When Click on +Add or Edit Query button
    And Enter Query name
      |Query name|
      |Test+|
    And Click on +Add query block
    Then Click on select field and select filter from dropdown
      |filter       |
      |Document Type|
    And Select Operator
      |Operator|
      |   =    |
    And Verify values on query block
      |value|
      |4 Way|
      | DN  |
    And Select value on query block
      |value|
      | DN  |

  @TC-1700
  Scenario:Create Query block using EB-1 LEI ID field
    When Click on +Add or Edit Query button
    And Enter Query name
      |Query name|
      |Test+|
    And Click on +Add query block
    Then Click on select field and select filter from dropdown
      |filter       |
      |EB-1 LEI ID|
    And Select Operator
      |Operator|
      |   =    |
    And Select value on query block
      |value|
      |5493008PI3RG83GCLT79|
    And Click on Save & Apply

  @TC-1701
  Scenario:Create Query block using EB-1 LEI Name field
    When Click on +Add or Edit Query button
    And Enter Query name
      |Query name|
      |Test+|
    And Click on +Add query block
    Then Click on select field and select filter from dropdown
      |filter       |
      |EB-1 LEI ID|
    And Select Operator
      |Operator|
      |   =    |
    And Select value on query block
      |value|
      |5493008PI3RG83GCLT79|
    And Click on Save & Apply