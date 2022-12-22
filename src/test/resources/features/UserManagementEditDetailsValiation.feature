Feature: Validation of User Management Edit Details Screen Elements

  Scenario: User Information should be visible on the screen
    Given User is on User Management Edit Details screen
    When User will reach User information column
    Then User will see all the information

    Scenario: User should be able to see all the LEI's
      Given User is on User Management Edit Details screen
      When User will search for the Org LEI
      And User will search for the Org type
      Then User should get a list of LEI's
#
#      Scenario: user should be able to cancel the changes
#        Given User is on User Management Edit Details screen
#        When User will perform actions
#        And User will click on the cancel button
#        Then User should observe no changes