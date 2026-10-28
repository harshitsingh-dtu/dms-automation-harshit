@PageNavigations @MasterNavigationFlow @prod_sanity
Feature: Master Application Navigation and Page Flow


  Scenario: Users management Application Navigation Flow
    Given User validates the App logo
    When User validates the Messages in header section
    And User validates the User Details in header section
    Then User validates the Help in header section

  Scenario Outline: Validate Standard Application Navigation for <ScreenName>
    Given User navigates to screen "<ScreenName>" under menu "<ParentMenu>"
    Then User verifies the screen header is "<ExpectedHeader>"

    Examples:
      | ParentMenu         | ScreenName                       | ExpectedHeader                      |
      | None               | Users management                 | Users & notifications management    |
      | Organisations      | Organisations management         | Organisations                       |
      | Organisations      | Alternate legal entity names     | Legal Entities                      |
      | Organisations      | CreditLink override              | Organisations                       |
      | Document           | Create new document              | Create new document                 |
      | Document           | All documents                    | Documents                           |
      | Document           | Bulk request                     | Bulk request                        |
      | Document           | Approval request                 | Approval access request             |
      | Document           | Documents access request         | Documents access request            |
      | Document           | Document Frameworks              | Document Frameworks (DF)            |
      | Groups & templates | Currencies groups                | Currencies & currencies-pair groups |
      | Groups & templates | Product groups                   | Product groups                      |
      | Groups & templates | Approval groups                  | Approval groups                     |
      | Groups & templates | Approval matrices                | Approval matrices                   |
      | Groups & templates | Document templates               | Document templates                  |
      | Groups & templates | USP Riders                       | USP Riders                          |

  @Navigation @ModalScreens
  Scenario Outline: Validate Modal Application Navigation for <ScreenName>
    Given User navigates to screen "<ScreenName>" under menu "<ParentMenu>"
    Then User verifies the popup modal header is "<ExpectedHeader>" and closes it

    Examples:
      | ParentMenu            | ScreenName                     | ExpectedHeader                 |
      | CreditLink management | Delete DN credit in CreditLink | Delete DN Credit In CreditLink |
      | CreditLink management | Resync DN's to CreditLink      | Resync DN's To CreditLink      |

  Scenario: Validate Customer Support Url and email
    Given User is on the all document screen
    Then User clicks on "Help"
    Then User clicks on "About OSTTRA"
    And Verify mail and web are hyperlinks
    Then Click on close icon
    And User clicks on the profile menu
    Then User clicks on "View Profile"
    Then User clicks on "Help & Support"