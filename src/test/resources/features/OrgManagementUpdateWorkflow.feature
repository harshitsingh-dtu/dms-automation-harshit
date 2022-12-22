Feature: Workflow for Organization Management Update Functionality
#
#  @OrgUpdateWorkflow
#  Scenario: User is able to make updates in the Org LEI
#    Given User is on the Organization Screen
#    When User will search for the Org LEI
#    And User will reach on the Update screen
#    Then User is able to perform the actions
#    And User is able to save the changes
#
#  @OrgUpdateWorkflow
#  Scenario: User is able to make cancel the updates in the Org LEI
#    Given User is on the Organization Screen
#    When User will search for the Org LEI
#    And User will reach on the Update screen
#    Then User is able to perform the actions
#    And User is able to cancel

  @OrgUpdateWorkflow
  Scenario: User is able to update PB org type
    Given User is on the organization update screen
    When User searches for the LEI in the search bar
    Then User is able to change the status of PB org type
    And Save the changes by clicking on submit

  Scenario: User is able to update EB org type
    Given User is on the organization update screen
    When User searches for the LEI in the search bar
    Then User is able to change the status of EB org type
    And Save the changes by clicking on submit

  Scenario: User is able to update Client org type
    Given User is on the organization update screen
    When User searches for the LEI in the search bar
    Then User is able to change the status of Client org type
    And Save the changes by clicking on submit

#  Scenario: User is able to Discard the chenges on the update screen
#    When User searches for the LEI in the search bar
#    Then User will perform the required actions
#    And Discard the changes by clicking on cancel

