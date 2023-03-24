@DMS-1 @DMS-12 @DMS-278
@smoke
Feature: Validation of User Management Edit Details Screen Elements
  Scenario: User Information should be visible on the screen
    Given User is on User Management Edit Details screen
    |users|
    |anita|
    Then User will see all the information

    @smoke
    Scenario: User should be able to see all the LEI's
      Given User is on User Management Edit Details screen
        |users|
        |anita|
      When User will search lei on the screen Org LEI
        |Org LEI|
        |CITIGROUP INC.|
      And User will search org type on the screen Org type
        |Org type|
        |PB|
      Then User should get a list of LEI's
#  Examples:
#  |Org LEI||Org type|
#  |CITIGROUP INC.||PB|

#
#      Scenario: user should be able to cancel the changes
#        Given User is on User Management Edit Details screen
#        When User will perform actions
#        And User will click on the cancel button
#        Then User should observe no changes