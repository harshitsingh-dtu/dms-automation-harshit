@smoke
@document_type=4-way
@document_type=3-way
@approval_group
@approval_matrix

Feature: Add Filters on Approval Matrix and Group (DocType, LEI, Org Type)

  @TC-1892
  Scenario: Verify if filters are visible on Approval Group Listing screen
    Given User is on Approval Group Screen
    Then Verify if user is on the approval group screen
    And User should be able to see all information on the approval group screen

  @TC-1894
  Scenario: Validate LEIs filter on Approval Group Listing screen
    Given User is on Approval Group Screen
    Then Verify if user is on the approval group screen
    When User clicks on select LEI dropdown and see all LEIs name in the dropdown on the approval group listing screen
       | Select LEI |
       | 1355 STORM PARKWAY LLC |
       | ANAND BHAWAN |
       | OSTTRA |
       | 3243575 CANADA INC. |
       | AWC Process Solutions Ltd. |
    Then User will be able to input LEI in the select LEI column and see corresponding result for the selected LEI on approval group listing screen
       |Select LEI|
       | CITIGROUP INC. |

    @TC-1895
    Scenario: Validate Org type filter on Approval Group Listing screen
      Given User is on Approval Group Screen
      Then Verify if user is on the approval group screen
      When User will click on select Org type dropdown and see corresponding list
      Then User will be able to input Org type in the Org type column for approval group and see corresponding result for the selected Org type
       |org type |
       | Client |

    @TC-1896
    Scenario: Validate Doc type filter on Approval Group Listing screen
      Given User is on Approval Group Screen
      Then Verify if user is on the approval group screen
      When User will click on select Doc type dropdown and see corresponding list
      Then User will be able to input Doc type in the Doc type column for approval group and see corresponding result for the selected Doc type
        |doc type|
        | 4 Way |

    @TC-1893
    Scenario: Verify if filters are visible on Approval Matrix Listing screen
      Given User is on approval matrix listing screen
      Then User will be able to see create approval matrix button
      And User will be able to see search bar
      And User will be able to see organization name, LEIs name, org type, doc type, created on, action
      And User will be able to see Update button
      And User will be able to see select LEI, Org type and Doc type filter

    @TC-1897
    Scenario: Validate LEIs filter on Approval Matrix Listing screen
      Given User is on approval matrix listing screen
      When User clicks on select LEI dropdown and see all LEIs name in the dropdown on the approval matrix listing screen
        | Select LEI |
        | 1355 STORM PARKWAY LLC |
        | ANAND BHAWAN |
        | OSTTRA |
        | 3243575 CANADA INC. |
        | AWC Process Solutions Ltd. |
      Then User will be able to input LEI in the select LEI column and see corresponding result for the selected LEI on approval matrix listing screen
        |Select LEI|
        | CITIGROUP INC. |

    @TC-1898
    Scenario: Validate Org type filter on Approval Matrix Listing screen
      Given User is on approval matrix listing screen
      When User will click on select Org type dropdown and see corresponding list
      Then User will be able to input Org type in the Org type column for approval matrix and see corresponding result for the selected Org type
        |org type|
        | Client |

    @TC-1899
    Scenario: Validate Doc type filter on Approval Matrix Listing screen
      Given User is on approval matrix listing screen
      When User will click on select Doc type dropdown and see corresponding list
      Then User will be able to input Doc type in the Doc type column for approval matrix and see corresponding result for the selected Doc type
        |doc type|
        | DN |