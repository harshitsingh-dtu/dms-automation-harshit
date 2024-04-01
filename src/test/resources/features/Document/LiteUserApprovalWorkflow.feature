@DMS-496
@smoke @document
@dmsphase1
Feature: Workflow for Lite User Approval Validation

  Scenario: User is able to create a Document with Lite User
    Given User is on the Dashboard page and navigate to Create Document Page
    Then User is able to create a Document with Lite User as Participants
      | Document Type | Acting As | Prime Broker 1 | Clients 1                       | Prime Broker 2        | Clients 2            |
      | 4 Way         | Client        |AURIOLUS FINVEST PRIVATE LIMITED|ANAND BHAWAN|Acuitas Group Holdings LLC|ALEKHYA PROPERTY DEVELOPMENTS PRIVATE LIMITED|
    Then User is able to approve the document with approval workflow with Lite User
    Then User is able to fill the enforcement rules
    Then User preview and submit the Document
    #No need for data change as we are just checking the document creation with lite user by providing random email
    And Now user will enter email in email pop up for lite user.
      |Enter Email 1|
      |abc25@gmail.com|
