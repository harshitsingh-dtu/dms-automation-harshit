@smoke
@document_type=4-way
@document_type=3-way
@user_management

Feature: User Management DocType UI Changes

    @TC-1586 @TC-1734
    Scenario: Validation of Update Screen
        Given User is on the User Onboarding Screen
        Then User will be able see all the Filters
        And User will be able to see the Column Names
        And User can search for the Existing User
        And User can search for New User
        And User will be able to see Edit Button
        And User will be able to see the Status Button
        And User will be able to see the Pagination
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        Then Corresponding information of user will be visible on the screen

    @TC-1605
    Scenario: Verify filtered item list for Doc Type filter
        Given User is on the User Onboarding Screen
        When User clicks on the Update Button
        Then User will click on the select Doc Type and see item list
             |filters|
             | 4 Way |
             |  DN   |

    @TC-1607
    Scenario: Validate Case Sensitivity for Doc Type filter
        Given User is on the User Onboarding Screen
        When User clicks on the Update Button
        Then User will be able to see Doc type for different case sensitive Doc type name
            |Doc Type |
            |4     |
            |4 W   |
            |d     |
            |D     |
            |Dn    |
            |4 wAy |
            |43rsf |
            |4 waygg |

    @TC-1606
    Scenario: Validate Displayed Data for Doc Type filter
        Given User is on the User Onboarding Screen
        When User clicks on the Update Button
        And User will enter Doc Type filter then correspondence data should be visible for added LEI
            |Doc Type|
            | 4 Way |

    @TC-1608
    Scenario: Verify Static Information for User
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        Then User will select Doc type filter and verify changes in user information section
            |Doc Type|
            | 4 Way |

    @TC-1609
    Scenario: Validate Doc Type Column Data
        Given User is on the User Onboarding Screen
        When User clicks on the Update Button
        Then Doc Type column should be visible
        And User will enter Doc Type filter then correspondence data should be visible for added LEI
            |Doc Type|
            | DN |

    @TC-1612
    Scenario: Validate search functionality for diff doc types - 4 way
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter for added LEI and select Doc type
            |Doc Type|
            | 4 Way |
        And User will search for the LEI that belongs to 4 Way
            |LEI Name|
            | CITIC Capital China Partners III, L.P. |
        Then User is able to verify corresponding result in the LEIs,Org type and Doc type section
        And User will search for the LEI that doesn't belongs to 4 Way
            |LEI Name|
            | JPMORGAN CHASE & CO. |
        Then User is able to verify corresponding result in the LEIs,Org type and Doc type section

    @TC-1613
    Scenario: Validate search functionality for diff doc types - DN
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter for added LEI and select Doc type
            |Doc Type|
            | DN |
        And User will search for the LEI that belongs to DN
            |LEI Name|
            | CITIGROUP INC. |
        Then User is able to verify corresponding result in the LEIs,Org type and Doc type section
        And User will search for the LEI that doesn't belongs to DN
            |LEI Name|
            | JPMORGAN CHASE & CO. |
        Then User is able to verify corresponding result in the LEIs,Org type and Doc type section

    @TC-1615
    Scenario: Validate search functionality for Org type- EB
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter and select Doc type
            |Doc Type|
            | DN |
        And User will select the LEI for DN Doc type
        And Clicks on the select Org type
        Then User is able to verify that EB Org type is visible or not


    @TC-1735
    Scenario: Validation of Doc Type Dropdown for doc type- DN
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |mahesh shelkel|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter and select Doc type
            |Doc Type|
            | DN |
        And User will be able to check that LEI Dropdown is clickable or not

    @TC-1736
    Scenario: Validation of Doc Type Dropdown for doc type- 4 way
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |mahesh shelkel|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter and select Doc type
            |Doc Type|
            | 4 Way |
        And User will be able to check that LEI Dropdown is clickable or not

    @TC-1737
    Scenario: Validation of select LEIs Dropdown for doc type- DN
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter and select Doc type
            |Doc Type|
            | DN |
        And User will select the LEI for DN Doc type

    @TC-1738
    Scenario: Validation of select LEIs Dropdown for doc type- 4 way
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |mahesh shelkel|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter and select Doc type
            |Doc Type|
            | 4 Way |
        And User will select the LEI for 4 Way Doc type

    @TC-1740
    Scenario: Validation of Org type dropdown for doc type- DN
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter and select Doc type
            |Doc Type|
            | DN |
        And User will select the LEI for DN Doc type
        And User will select the Org Type for DN Doc type
            |Org Type|
            | EB |

    @TC-1739
    Scenario: Validation of Org type dropdown for doc type- 4 way
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter and select Doc type
            |Doc Type|
            | 4 Way |
        And User will select the LEI for 4 Way Doc type
        And User will select the Org Type for 4 Way Doc type
            |Org Type|
            | PB |

    @TC-1603
    Scenario: Validation of LEIs, Org type & Doc type mapping for doc type- 4 way
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        And User will select Doc type under added LEI column
            |doc type|
            | 4 Way |
        And User will select LEI Name under added LEI column
            |LEI Name      |
            |CITIC Capital China Partners III, L.P.|
        And User will select Org type under added LEI column
            |org type|
            |PB |
        Then Check if above combination is present or not if present then remove it
            |User|
            |harsh kaushik|
        Then User will input LEI, Org type and Doc type mapping and click add and check combination
            |Doc Type|    LEI Name    |Org Type|
            | 4 Way  | CITIC Capital China Partners III, L.P. | PB |


    @TC-1616
    Scenario: Validation of LEIs, Org type & Doc type mapping for doc type- DN
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        And User will select Doc type under added LEI column
            |doc type|
            | DN |
        And User will select LEI Name under added LEI column
            |LEI Name      |
            |CITIC Capital China Partners III, L.P.|
        And User will select Org type under added LEI column
            |org type|
            |EB  |
        Then Check if above combination is present or not if present then remove it
            |User|
            |harsh kaushik|
        Then User will input LEI, Org type and Doc type mapping and click add and check combination
            |Doc Type|    LEI Name    |Org Type|
            | DN  | CITIC Capital China Partners III, L.P. | EB |


    @TC-1741
    Scenario: Verify if mapping for doc type- DN already exists, Error is displayed
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |harsh kaushik|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter and select Doc type
            |Doc Type|
            | DN |
        And User will select the LEI for DN Doc type
        And User will select the Org Type for DN Doc type
            |Org Type|
            | EB |
        Then User clicks on Add button
        And Check corresponding combination already exists

    @TC-1742
    Scenario: validate remove mapping functionality for diff doc types - DN
        Given User is on the User Onboarding Screen
        When User will search for Existing User
            |User|
            |shivani jadon|
        And User clicks on the Update Button
        And User will select Doc type under added LEI column
            |doc type|
            | DN |
        And User will select LEI Name under added LEI column
            |LEI Name|
            |CITIC Capital China Partners III, L.P.|
        And User will select Org type under added LEI column
            |org type|
            |PB  |
        Then Check if above combination is present or not if present then remove it
            |User|
            |shivani jadon|
        When User will input LEI Org type and Doc type mapping and click add
            |Doc Type|    LEI Name    |Org Type|
            | DN  | CITIC Capital China Partners III, L.P. | PB |
        And Clicks on submit button
        When User will search for Existing User
            |User|
            |shivani jadon|
        And User clicks on the Update Button
        Then User will set doc type filter as DN
            |Doc Type|
            | DN |
        And User will search for the LEI that belongs to DN
            |LEI Name|
            | CITIC Capital China Partners III, L.P. |
        And Clicks on remove icon and Submit
        Then User search for the same user
            |User|
            |Shivani Jadon|
        And User clicks on the Update Button
        Then User will click on the Doc Type filter for added LEI and select Doc type
            |Doc Type|
            | DN |
        And User will search for the LEI that belongs to DN
            |LEI Name|
            | CITIC Capital China Partners III, L.P. |
        And Corresponding result should be visible

    Scenario: Validate Pagination
        Given User is on document tab on the side menu
        Then  Documents access request should be visible to the user
        When User clicks on document access request
        Then User will be redirected to documents access request screen
        And User can see Showing Page
        And User can see Records Per Page
        And User can see Current Read Count
        And when the User is on the first page then prev button should be disabled
        And when the User is on the last page then next button should be disabled