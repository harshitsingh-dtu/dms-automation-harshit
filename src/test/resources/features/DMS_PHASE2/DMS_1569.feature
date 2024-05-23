@dmsphase2
@document_type=3-way
@smoke
@DMS-1569
Feature: DMS-1569 Single Edit Document Doc type-DN
  Background:
    Given User is on document listing screen
    And Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
    When select DN from doc type filter
      |filters|
      |DN     |

  @TC-1725
 Scenario Outline: Single Edit for document type DN- Verify if Edit button is visible
    And Click on document status filter set the "<filter>"
    And Click on Document ID Search "<documentID>"
    Then Edit button should be visible to the user under the Action column
    And Apply Quit
    Examples:
      |filter  |documentID|
      |Draft   |DN-486473-A|
      |Enforced|DN-230852-A|

  @TC-1726
 Scenario Outline:Single Edit for doc type DN- verify the Draft documents Edit screen
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    Then All the tabs should be present on the edit screen for Draft "<DocType>"
    Examples:
      |filter  |documentVersionID|DocType|
      |Draft   |DN-486473-A-001  |  DN   |
#//---------------------------------------------
  @TC-1727
 Scenario Outline:Single Edit for doc type DN- verify the elements of Approval Workflow Edit screen for Enforced documents
    And Click on document status filter set the filter "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    And Select "<ActingAs>" And "<ActionType>"
    And click on the submit button on pop up screen
    Then All the tabs should be present on the edit screen for Enforced "<DocType>"
    And Verify elements for APPROVAL WORKFLOW
    Examples:
      |filter   |documentVersionID|ActingAs    |      ActionType      |DocType|
      |Enforced |DN-  |ANAND BHAWAN|EDIT APPROVAL WORKFLOW|  DN   |

  @TC-1729
 Scenario Outline:Single Edit for doc type DN- verify the elements of Enforcement Rules Edit screen for Enforced documents
    And Click on document status filter set the filter "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    And Select "<ActingAs>" And "<ActionType>"
    And click on the submit button on pop up screen
    Then All the tabs should be present on the edit screen for Enforced "<DocType>"
#    Checking req.
    And Verify elements for EDIT ENFORCEMENT RULES
    Examples:
      |filter   |documentVersionID|ActingAs    |       ActionType     |DocType|
      |Enforced |DN-|ANAND BHAWAN|EDIT ENFORCEMENT RULES|  DN   |

  @TC-1730
 Scenario Outline:Single Edit for doc type DN- verify the elements of Legal Terms Edit screen for Enforced documents
    And Click on document status filter set the filter "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    And Select "<ActingAs>" And "<ActionType>"
    And click on the submit button on pop up screen
    Then All the tabs should be present on the edit screen for Enforced "<DocType>"
    And Verify elements for EDIT LEGAL TERMS
    Examples:
      |filter   |documentVersionID|ActingAs    |   ActionType   |DocType|
      |Enforced |DN-|ANAND BHAWAN|EDIT LEGAL TERMS|  DN   |

  @TC-1748
 Scenario Outline:Single Edit for doc type DN- verify the elements of Auth scope Edit screen for Draft documents
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    Then All the tabs should be present on the edit screen for Draft "<DocType>"
    And Click on Auth Scope tab
    And Verify elements for Auth Scope tab
    Examples:
      |filter  |documentVersionID|DocType|
      |Draft   |DN-486473-A-001|  DN   |


  @TC-1751
  Scenario Outline: :Single Edit for doc type DN- verify the elements of Auth scope Edit screen for Enforced documents
    And Click on document status filter set the filter "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    And Select "<ActingAs>" And "<ActionType>"
    And click on the submit button on pop up screen
    Then All the tabs should be present on the edit screen for Enforced "<DocType>"
    And Verify elements for REMOVE CURRENCY
    Examples:
      |filter   |documentVersionID|ActingAs    |  ActionType   |DocType|
      |Enforced |DN-  |ANAND BHAWAN|REMOVE CURRENCY|  DN   |

  @TC-1749
 Scenario Outline:Single Edit for doc type DN- verify the elements of Limit scope Edit screen for Draft documents
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    Then All the tabs should be present on the edit screen for Draft "<DocType>"
    And Click on limit Scope Tab
    And Verify elements for limit Scope Tab
    Examples:
      |filter  |documentVersionID|DocType|
      |Draft   |DN-  |  DN   |

    #//---------------------------------------------


  @TC-1752
 Scenario Outline:Single Edit for doc type DN- verify the  Approval Workflow functionality for Enforced documents
    And Click on document status filter set the filter "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    And Select "<ActingAs>" And "<ActionType>"
    And click on the submit button on pop up screen
    Then All the tabs should be present on the edit screen for Enforced "<DocType>"
    And Verify elements for APPROVAL WORKFLOW
    And Drag the participant to the document action vs approval sequence
      |Participants      |Document_Action           |Approval_sequence|
      |Prime Broker - 1  |NEW DOCUMENT              |3                |
      |Initiator         |EDIT APPROVAL WORKFLOW    |3                |
    Examples:
      |filter   |documentVersionID|ActingAs      |      ActionType      |DocType|
      |Enforced |DN-  |CITIGROUP INC.|EDIT APPROVAL WORKFLOW|  DN   |

  @TC-1753
 Scenario Outline:Single Edit for doc type DN- verify the Enforcement Rules functionality for Enforced documents
    And Click on document status filter set the filter "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    And Select "<ActingAs>" And "<ActionType>"
    And click on the submit button on pop up screen
    Then All the tabs should be present on the edit screen for Enforced "<DocType>"
#    Checking req.
    And Verify elements for EDIT ENFORCEMENT RULES
    And Set the ENFORCEMENT RULES
      |For new document   |For amendment    |For termination    |value |Duration |
      |Immediate          |Schedule        |Schedule           |1     |hour  |
#    And Click on Submit for Approval button
    Examples:
      |filter   |documentVersionID|  ActingAs  |       ActionType     |DocType|
      |Enforced |                 |            |EDIT ENFORCEMENT RULES|  DN   |

  @TC-1754
 Scenario Outline:Single Edit for doc type DN- verify the functionality of Legal Terms for Enforced documents
    And Click on document status filter set the filter "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    And Select "<ActingAs>" And "<ActionType>"
    And click on the submit button on pop up screen
    Then All the tabs should be present on the edit screen for Enforced "<DocType>"
    And Verify elements for EDIT LEGAL TERMS
#    Pass value by random string
    And click on ck Editor Type into all document content
#    And Click on Submit for Approval button
#    If we didn't pass the document version ID. We don't need to change it every time.
#    also need to skip Acting As lei name
    Examples:
      |filter   |documentVersionID|ActingAs    | ActionType  |DocType|
      |Enforced |                 |             |EDIT LEGAL TERMS|  DN   |

  @TC-1755
 Scenario Outline:Single Edit for doc type DN- verify the Remove Currency functionality of Auth scope for Enforced documents
    And Click on document status filter set the filter "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    And Select "<ActingAs>" And "<ActionType>"
    And click on the submit button on pop up screen
    Then All the tabs should be present on the edit screen for Enforced "<DocType>"
    And Verify elements for REMOVE CURRENCY
#    pending
    And click on the currencies or currencies pair to be removed
#    And Click on Submit for Approval button
    Examples:
      |filter   |documentVersionID|ActingAs    |  ActionType   |DocType|
      |Enforced |DN-  |ANAND BHAWAN|REMOVE CURRENCY|  DN   |

  @TC-1756
 Scenario Outline:Single Edit for doc type DN- verify the Remove Product functionality of Auth scope for Enforced documents
    And Click on document status filter set the filter "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on on edit button
    And Select "<ActingAs>" And "<ActionType>"
    And click on the submit button on pop up screen
    Then All the tabs should be present on the edit screen for Enforced "<DocType>"
    And Verify elements for REMOVE PRODUCTS
    And click on the Delete button for the product to be removed
#    And Click on Submit for Approval button
    Examples:
      |filter   |documentVersionID|ActingAs    |  ActionType   |DocType|
      |Enforced |DN-  |ANAND BHAWAN|REMOVE PRODUCTS|  DN   |

#    -----------------------------------------------------------------

  @TC-1757
 Scenario Outline:Single Edit for doc type DN- Verify if Edit button is visible for VIEW_OWN permission
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |Mahesh Shelkel|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |DN_ORG_VIEWONLY_USER|
    And Remove roles
      |roles|
    |4W_ORG_VIEWONLY_USER|
    |4W_DOCUMENT_APPROVER|
    |4W_APPROVAL_MANAGER|
    |4W_ORG_USER|
    |DN_ORG_USER|
    |DN_APPROVAL_MANAGER|
    |DN_DOCUMENT_APPROVER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |mahesh.shelke@osttra.com|
    And user types in the password and submit
      |password|
      |Dummy@1234|
    And Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
    When select DN from doc type filter
      |filters|
      |DN     |
    And Click on document status filter set the filter Draft and Check edit button
      |filter|
      |Draft  |
    And Verify elements for draft documents if user have VIEW_OWN permission only
    And Refresh web page
    And Click on document status filter set the filter Enforced
      |filters|
      |Enforced|
    And Click on Document Version ID Search "<documentVersionID>"
    And Verify elements for enforced documents if user have VIEW_OWN permission only
    Examples:
      |documentVersionID|
      |DN-  |


  @TC-1759
 Scenario Outline:Single Edit for doc type DN- Verify if Edit button is visible for VIEW_ALL permission
    And User clicks on User management
    And User reaches the User Management screen
    And User will search for the User
      |User|
      |app user|
    And User will reach on the Edit Details screen
    And user will assign role
      |roles|
      |OSTTRA_PSUSER|
      |OSTTRA_OPSUSER|
    And Remove roles
      |roles|
      |4W_ORG_VIEWONLY_USER|
      |4W_DOCUMENT_APPROVER|
      |4W_APPROVAL_MANAGER|
      |4W_ORG_USER|
      |DN_ORG_USER|
      |DN_APPROVAL_MANAGER|
      |DN_DOCUMENT_APPROVER|
      |DN_ORG_VIEWONLY_USER|
    And Assign at least one LEI with DN document type
    And Click on Submit on role assigning screen
    And User will logout of the application
    When user types in the email id
      |email id|
      |app_svc_user@osttra.com|
    And user types in the password and submit
      |password|
      |dummy_pass|
    And Click on the column selection button
    And select filter and click on apply button verify filter is added on listing screen
      |filter|
      |Document Type|
    When select DN from doc type filter
      |filters|
      |DN     |
    And Click on document status filter set the filter Draft and Check edit button
      |filter|
      |Draft  |
    And Verify elements for draft documents if user have VIEW_ALL permission only
    And Refresh web page
    And Click on document status filter set the filter Enforced
      |filters|
      |Enforced|
    And Click on Document Version ID Search "<documentVersionID>"
    And Verify elements for enforced documents if user have VIEW_ALL permission only
    Examples:
      |documentVersionID|
      |DN-  |

  @TC-1765
 Scenario Outline:Single Edit for doc type DN- verify the document actions visible for Draft documents
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    Then Verify elements for Draft document on all document listing screen
    Examples:
      |filter  |documentVersionID|
      |Draft   |DN-  |

  @TC-1764
Scenario Outline:Single Edit for doc type DN- verify the document actions visible for Enforced documents
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    Then Verify elements for Enforced document on all document listing screen
    Examples:
      |filter  |documentVersionID|
      |Enforced|DN- |

  @TC-1766 #Exclude
  Scenario:Single Edit for doc type DN- verify the document actions visible for in-approval documents

  @TC-1767
 Scenario Outline:Single Edit for doc type DN- verify the document actions visible for Approved documents
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    Then Verify elements for Approved document on all document listing screen
    Examples:
      |filter  |documentVersionID|
      |Approved|       DN        |

  @TC-1768
 Scenario Outline:Single Edit for doc type DN- verify the document actions visible for Rejected documents
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    Then Verify elements for Rejected document on all document listing screen
    Examples:
      |filter  |documentVersionID|
      |Rejected| DN-755084-A-001 |

  @TC-1769
 Scenario Outline:Single Edit for doc type DN- verify the document actions visible for Cancelled documents
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    Then Verify elements for Cancelled document on all document listing screen
    Examples:
      |filter   |documentVersionID|
      |Cancelled|       DN        |
  @TC-1770
 Scenario Outline:Single Edit for doc type DN- verify the document actions visible for Terminated documents
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    Then Verify elements for Terminated document on all document listing screen
    Examples:
      |filter     |documentVersionID|
      |Terminated |       DN        |

  @TC-1771
 Scenario Outline:Single Edit for doc type DN- verify the document actions visible for Expired documents
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    Then Verify elements for Expired document on all document listing screen
    Examples:
      |filter |documentVersionID|
      |Expired| DN-116196-A-001 |

  @TC-1772
 Scenario Outline:Single Edit for doc type DN- verify if user is able to Approve document
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on the Approve button
    And Verify elements for Approve popup
    Examples:
      |filter     |documentVersionID|
      |In-approval| DN- |


  @TC-1773
 Scenario Outline:Single Edit for doc type DN- verify if user is able to Reject document
    And Click on document status filter set the "<filter>"
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on the Reject button
    And Verify elements for Reject popup
    Examples:
      |filter     |documentVersionID|
      |In-approval| DN- |



  @TC-1774
 Scenario Outline:Single Edit for doc type DN- verify if user is able to cancel document
    And Click on Document Version ID Search "<documentVersionID>"
    And User will click on cancel button
    And Verify pop up "<PopUp_text>"
    And Click on NO button
    Examples:
     |documentVersionID|PopUp_text|
     | DN-             |Are you sure you want to cancel the document version?|

  @TC-1775
 Scenario Outline:Single Edit for doc type DN- verify if user is able to compare document
    And Click on Document Version ID Search "<documentVersionID>"
    And Click on the compare button
    #pending
    And Verify elements on compare page
    Examples:
      |documentVersionID|
      | DN-             |

  @TC-1776
 Scenario Outline:Single Edit for doc type DN- verify if user is able to Terminate document
    When Click on Document Version ID Search "<documentVersionID>"
    And Click on document status filter set the "<filter>"
    And Click on the Terminate button
    And Select "<ActingAs>"
    Then Verify elements on Terminate popUp
    And Click on submit button of popup
    And verify toast notification should be display
    Examples:
      |documentVersionID| filter |ActingAs|
      | DN-             |Enforced|        |
