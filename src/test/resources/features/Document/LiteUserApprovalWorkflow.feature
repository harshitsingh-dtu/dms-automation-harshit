@DMS-496
@smoke @document
Feature: Workflow for Lite User Approval Validation

  Scenario: User is able to create a Document with Lite User
    Given User is on the Dashboard page and navigate to Create Document Page
    Then User is able to create a Document with Lite User as Participants
      | Document Type | Acting As | Prime Broker 1 | Clients 1    | Prime Broker 2 | Clients 2  |
      | 4 Way         | PB        |AWC Process Solutions Ltd.|CHECKOUT PAYMENTS GROUP LIMITED |  OSTTRA    | Birla group holdings |
    Then User is able to approve the document with approval workflow with Lite User
    Then User is able to fill the enforcement rules
    Then User preview and submit the Document
    And Now user will enter email in email pop up for lite user.

  Scenario: User is able to approve the Document with Lite User
    Given User is on the Dashboard
    Then User will fetch the link from Email
    And click on Approve or Reject button
    Then User will fetch the OTP from mail