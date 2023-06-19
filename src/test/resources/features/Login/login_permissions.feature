Feature: Verifying User login according to the permissions assigned
#
#  Scenario: Verify login if user is active in the system
#    When user is active and tries to login
#    Then user is redirected to login screen
#
  Scenario: Verify login if user is in active in the system
    When user is inactive and tries to login
    Then User not found alert should be visible
#
#
#  Scenario: Verify login if user belongs to lite lei org type
#    When user belongs to lite lei org type and tries to login
#    Then User not found alert should be visible
#  Scenario: Verify login if user belongs to online lei org type
#    When user belongs to online lei org type and tries to login
#    Then user is redirected to login screen
