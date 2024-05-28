@smoke
@document_type=4-way
Feature: Validation of Profile Details features/functionality

  @TC-1571
  Scenario: Verify User is able to reach the Profile Details screen
    Given User has logged in using credentials
    When User clicks on the profile button
    Then Verify that user is on Profile Details Screen

@TC-1571
  Scenario: Verify if Profile Details button is visible
    Given User has logged in using credentials
    When User is on the landing Screen
    Then User should be able to see the Profile Details Button

@TC-1572
  Scenario: Validate the Profile Details screen
    Given User has logged in using credentials
    When User clicks on the profile button
    Then Verify if user is able to see Profile Details tab,Reset Password tab and Help and Support tab
    Then User clicks on the Profile Details Tab
    And Verify user is able to see all the information on the profile screen

@TC-1573
  Scenario: Validate the Reset Password screen
    Given User has logged in using the credentials
    Then User clicks on the profile button
    Then User clicks on the Reset Password Tab
    And Validate the Reset Password Screen

@TC-1574
#  this will break
  Scenario: Validate the Reset Passsword functionality
    Given User has logged in using the credentials
    Then User clicks on the profile button
    Then User clicks on the Reset Password Tab
    Then User will search for current password,new password and confirm password
      |Current Password|New Password|Confirm Password|
      |dummy_pass|dummy_pass@123|dummy_pass@123|
    And User will submit the changes made

@TC-1575
  Scenario: Validate the Help&Support screen
    Given User has logged in using the credentials
    Then User clicks on the profile button
    Then User clicks on the Help and Support Tab
    And Validate the Help and Support Screen