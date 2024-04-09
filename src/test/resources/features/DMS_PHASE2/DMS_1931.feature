@smoke
@document_type=3-way
  Feature: As a user, I should be able to add general terms based on selected participants
    Background: User is on All Document listing screen
      Given User is on the Dashboard

    @TC-2109
    Scenario: Validate General Tab is visible to the User, While Creating Documents
      When User clicks on Create New Document
      When User will fill in all the fields
        | Prime Broker |
        |osttra|
#      And User clicks on Next button
#      Then Document Create Successfully message should be visible to the User and would be redirected to next screen
#      And General Tab should be visible to the User, along with the other tabs