#@Regression @Document @DMGS-10108
#  USer story delayed/ yet to be developed

Feature: DMGS-10108 - Refactor Dashboard Dropdown Filters to Support Cascading Logic and Option Pinning

  Background:
    Given User is on the Dashboard
#    And User clicks on Column Selection button
#    And User will search for column, selects it if not already selected and validates the same on Document listing screen
#      | Column Name    |
#      | PB-1 Legal Entity Name  |
#      | PB-2 Legal Entity Name  |
#      | Client-1 Legal Entity Name   |
#      | Client-2 Legal Entity Name   |
#      | EB-1 Legal Entity Name     |

  # ==========================================
  # LENS 1: HAPPY PATH SCENARIOS
  # ==========================================

  @TC-020 @HappyPath
  Scenario Outline: Verify Dynamic Cascading Filter Evaluation Across All ODC Pages and Dropdown Columns
    Given User is on the "<Page>" screen
    When User opens the primary filter dropdown for "<PrimaryColumn>"
    And User selects option "<PrimaryValue>"
    Then The dependent filter dropdown "<DependentColumn>" dynamically re-evaluates available options
    And The dependent dropdown "<DependentColumn>" displays only records valid for "<PrimaryValue>"
    And Any unrelated options outside the active selection context are filtered out

    Examples:
      | Page                     | PrimaryColumn              | PrimaryValue                          | DependentColumn                 |
      | Dashboard                | PB-1 legal entity name     | OSTTRA INDIA SERVICES PRIVATE LIMITED | PB-2 Legal Entity Name          |
      | Dashboard                | PB-2 legal entity name     | BARCLAYS BANK PLC                     | PB-1 legal entity name          |
#      | Dashboard                | EB-1 legal entity name     | CITIBANK, N.A.                    | Client-1 legal entity name      |
#      | Dashboard                | Client-1 legal entity name | GOLDMAN SACHS & CO. LLC           | EB-1 Legal Entity Name          |
#      | Dashboard                | Client-2 legal entity name | MORGAN STANLEY & CO. INT          | Client-2 LEI                    |
#      | Dashboard                | Initiator                  | hsbc.test1@testsso.osttra.com     | Last updated by                 |
#      | Dashboard                | PB-1 legal entity name     | OSTTRA INDIA SERVICES PRIVATE LTD | Next approving group            |
#      | Document Frameworks      | PB name                    | OSTTRA INDIA SERVICES PRIVATE LTD | EB name                         |
#      | Document Frameworks      | EB name                    | BARCLAYS BANK PLC                 | Last updated by                 |
#      | Documents access request | select requester           | user.req@testsso.osttra.com       | select requester's legal entity |
#      | Documents access request | Select reviewer            | user.rev@testsso.osttra.com       | select reviewer's legal entity  |
#      | Approval access request  | select requester           | user.req@testsso.osttra.com       | select requester's legal entity |
#      | Approval access request  | Select reviewer            | user.rev@testsso.osttra.com       | select reviewer's legal entity  |
#      | Approval Groups          | select Legal entity name   | OSTTRA INDIA SERVICES PRIVATE LTD | Group Name                      |
#      | Approval matrix          | select Legal entity name   | BARCLAYS BANK PLC                 | Approval Group                  |
#      | Usp rider                | client                     | GOLDMAN SACHS & CO. LLC           | Rider Name                      |
#      | Approval Agreements      | PB legal entity name       | OSTTRA INDIA SERVICES PRIVATE LTD | PB LEI                          |
#      | Approval Agreements      | EB legal entity name       | CITIBANK, N.A.                    | EB LEI                          |
#      | Approval Agreements      | PB legal entity name       | OSTTRA INDIA SERVICES PRIVATE LTD | Last updated by                 |

#  Check after US comes in QA
  @TC-021 @HappyPath
  Scenario Outline: Verify Reverse Cascading from LEI Code to Legal Entity Name
    Given User is on the "<Page>" screen
    When User selects LEI code "<LEICode>" in filter dropdown "<LEIColumn>"
    Then The corresponding entity name dropdown "<EntityNameColumn>" dynamically narrows to "<ExpectedEntityName>"
    And No unrelated entity names remain selectable

    Examples:
      | Page                | LEIColumn    | LEICode              | EntityNameColumn           | ExpectedEntityName                    |
#      | Dashboard           | PB-1 LEI     | 254900SLCV8KI86BHL86 | PB-1 legal entity name     | OSTTRA INDIA SERVICES PRIVATE LIMITED |
#      | Dashboard           | EB-1 LEI     | 6SHGI4ZSSLCXXQSBB395 | EB-1 legal entity name     | BARCLAYS BANK PLC                 |
#      | Dashboard           | Client-1 LEI | W22LROWP2IHZNBB6K528 | Client-1 legal entity name | GOLDMAN SACHS & CO. LLC           |
#      | Approval Agreements | PB LEI       | 5493006MHB84DD0ZWV18 | PB legal entity name       | OSTTRA INDIA SERVICES PRIVATE LTD |
#      | Approval Agreements | EB LEI       | 6SHGI4ZSSLCXXQSBB395 | EB legal entity name       | BARCLAYS BANK PLC                 |

  @TC-022 @HappyPath
  Scenario: Multi-Column Cumulative Cascading Filter Refinement across Three Attributes
    Given User is on the "Dashboard" screen
    When User selects "OSTTRA INDIA SERVICES PRIVATE LTD" from "PB-1 legal entity name" filter
    Then The "EB-1 legal entity name" filter list updates to only show EBs linked with "OSTTRA INDIA SERVICES PRIVATE LTD"
    When User further selects "ACE URBAN RACE PRIVATE LIMITED" from "EB-1 legal entity name" filter
    Then The "Next approving group" filter list dynamically narrows to groups active for the selected PB-1 and EB-1 combination
    And The "Last updated by" filter list only displays user IDs who have updated documents matching both filters
    And The dashboard grid records count matches the cumulative intersection of both filters

  # ==========================================
  # LENS 2: BUSINESS RULES SCENARIOS
  # ==========================================

  @TC-120 @BusinessRule
  Scenario Outline: Selected Options Automatically Move and Remain Pinned at Top of Dropdown
    Given User is on the "<Page>" screen
    When User opens the filter dropdown for "<ColumnName>"
    And User selects option "<OptionToSelect>" from the middle or bottom of the list
    And User closes and reopens the "<ColumnName>" filter dropdown
    Then The option "<OptionToSelect>" is pinned at the top of the dropdown list
    And The option "<OptionToSelect>" is highlighted with a checked active state
    And The remaining unselected options are sorted below the pinned item

    Examples:
      | Page                 | ColumnName               | OptionToSelect                    |
      | Dashboard            | PB-1 legal entity name    | OSTTRA INDIA SERVICES PRIVATE LTD |
      | Dashboard            | Next approving group      | Operations Approvers Group        |
      | Document Frameworks  | Last updated by           | hsbc.test1@testsso.osttra.com     |
      | Approval matrix      | select Legal entity name  | BARCLAYS BANK PLC                 |
      | Approval Agreements  | EB legal entity name      | CITIBANK, N.A.                    |

  @TC-121 @BusinessRule
  Scenario Outline: Dependent Dropdowns Automatically Refresh When Primary Filter Is Cleared or Changed
    Given User is on the "<Page>" screen
    And User has applied primary filter "<PrimaryColumn>" with value "<InitialValue>"
    And Dependent dropdown "<DependentColumn>" has narrowed options
    When User clears the selection for "<PrimaryColumn>"
    Then The dependent filter dropdown "<DependentColumn>" immediately refreshes
    And The options in "<DependentColumn>" revert to the full set of valid options for the unconstrained view
    When User changes the selection for "<PrimaryColumn>" to "<NewValue>"
    Then The dependent filter dropdown "<DependentColumn>" refreshes to display options valid only for "<NewValue>"

    Examples:
      | Page                     | PrimaryColumn            | InitialValue                      | DependentColumn                 | NewValue                    |
      | Dashboard                | PB-1 legal entity name   | OSTTRA INDIA SERVICES PRIVATE LTD | PB-1 LEI                        | BARCLAYS BANK PLC           |
      | Document Frameworks      | PB name                  | OSTTRA INDIA SERVICES PRIVATE LTD | EB name                         | CITIBANK, N.A.              |
      | Documents access request | select requester         | user.req@testsso.osttra.com       | select requester's legal entity | admin.qa@testsso.osttra.com |
      | Approval Agreements      | PB legal entity name     | OSTTRA INDIA SERVICES PRIVATE LTD | PB LEI                          | BARCLAYS BANK PLC           |

  @TC-122 @BusinessRule
  Scenario: Multiple Selected Options Grouped and Pinned at Top in Deterministic Order
    Given User is on the "Dashboard" screen
    When User opens the "PB-1 legal entity name" filter dropdown
    And User selects multiple options:
      | Entity Name                       |
      | CITIBANK, N.A.                    |
      | BARCLAYS BANK PLC                 |
      | OSTTRA INDIA SERVICES PRIVATE LTD |
    And User closes and reopens the dropdown
    Then All 3 selected options are displayed pinned in a dedicated section at the top of the dropdown
    And Unselected entity options appear below a visual separator
    And The dependent "PB-1 LEI" filter reflects the combined union of LEIs for all 3 selected entities

  # ==========================================
  # LENS 4: NEGATIVE & VALIDATION SCENARIOS
  # ==========================================

  @TC-320 @Negative
  Scenario Outline: Dependent Dropdowns Gracefully Display Empty State When No Relevant Data Exists
    Given User is on the "<Page>" screen
    When User selects "<FilterValue>" in the "<PrimaryColumn>" dropdown
    And The selected record has no associated data for "<DependentColumn>"
    When User opens the "<DependentColumn>" filter dropdown
    Then The dropdown displays an empty state indicator "No options available"
    And No unrelated historical or global options are shown
    And The UI does not throw any unhandled runtime exceptions or console errors

    Examples:
      | Page                 | PrimaryColumn          | FilterValue                 | DependentColumn      |
      | Dashboard            | PB-1 legal entity name | Standalone Client Entity    | Next approving group |
      | Dashboard            | Initiator              | System Automation User      | Next approving group |
      | Document Frameworks  | PB name                | Bilateral Entity Without EB | EB name              |
      | Approval Agreements  | PB legal entity name   | Inactive Legal Entity       | Last updated by      |

  @TC-321 @Negative
  Scenario: Handling Mutually Exclusive Filter Criteria Across Cascading Dropdowns
    Given User is on the "Dashboard" screen
    When User selects "OSTTRA INDIA SERVICES PRIVATE LTD" in "PB-1 legal entity name"
    And User attempts to search for an unrelated LEI "NON_EXISTENT_LEI_9999" in "EB-1 LEI" filter
    Then The "EB-1 LEI" dropdown displays "No matches found"
    When User forces selection of a non-matching value via URL parameter or manual entry
    Then The Documents listing grid displays "No records found"
    And The total record count displays "0"
    And A "Reset Filters" action button is prominently offered to recover the view

  # ==========================================
  # LENS 5: EDGE CASES & BOUNDARIES
  # ==========================================

  @TC-420 @EdgeCase
  Scenario: Unselecting a Pinned Item Immediately Unpins and Restores Its Standard Alphabetical Position
    Given User is on the "Dashboard" screen
    And Option "OSTTRA INDIA SERVICES PRIVATE LTD" is currently selected and pinned at the top of "PB-1 legal entity name"
    When User opens the "PB-1 legal entity name" dropdown
    And User deselects the checkbox for "OSTTRA INDIA SERVICES PRIVATE LTD"
    Then The option is immediately unpinned from the top section
    And Upon reopening or scrolling, the option returns to its standard alphabetical sort order among unselected items
    And All dependent dropdowns ("PB-1 LEI", "Next approving group") refresh dynamically to remove the constraint

  @TC-422 @EdgeCase @Regression
  Scenario Outline: Prevent LEI Code and Name Mismatches During Rapid Cascading Selection
    Given User is on the "<Page>" screen
    When User selects entity name "<EntityName>" in filter dropdown "<EntityNameColumn>"
    And User rapidly toggles or updates the selection to "<AlternateEntityName>"
    Then The corresponding LEI dropdown "<LEIColumn>" immediately reflects only the LEI matching "<AlternateEntityName>"
    And No stale LEI code from "<EntityName>" remains displayed or selectable in "<LEIColumn>"
    And The table results strictly display records matching "<AlternateEntityName>" and its valid LEI

    Examples:
      | Page                | EntityNameColumn       | EntityName                        | AlternateEntityName | LEIColumn |
      | Dashboard           | PB-1 legal entity name | UBS AG                            | BARCLAYS BANK PLC   | PB-1 LEI  |
      | Dashboard           | EB-1 legal entity name | CITIBANK, N.A.                    | UBS AG              | EB-1 LEI  |
      | Approval Agreements | PB legal entity name   | OSTTRA INDIA SERVICES PRIVATE LTD | UBS AG              | PB LEI    |

