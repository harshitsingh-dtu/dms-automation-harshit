@regression
@userprofile
@document_type=4-way
Feature: Validation of Profile Details features/functionality

  @TC-2501 @TC-2503
  Scenario: Verify User is able to update their Profile Details & successful notification
    Given User has logged in using the credentials
    When  User is on Profile details screen
    And   User Click on edit icon
    And   User enter first & last name
      | First Name | Last Name |
      | test       | User      |
    And   User click on submit button
    Then  Validate successful message & updated name


  @TC-2505
  Scenario: Verify error message if there is no change found
    Given User has logged in using the credentials
    When  User is on Profile details screen
    And   User Click on edit icon
    And   User enter first & last name
      | First Name | Last Name |
      | test       | User      |
    And   User click on submit button
    Then  Validate unsuccessful message when no change found

@TC-2506
  Scenario: Verify error message if first name have more then 30 characters
    Given User has logged in using the credentials
    When  User is on Profile details screen
    And   User Click on edit icon
    And   User enter first & last name
      | First Name | Last Name |
      | 1234567890123456789012345678901       | User      |
    And   User click on submit button
    Then  Validate unsuccessful message when first name limit exceed
  @TC-2507
  Scenario: Verify error message if last name have more then 30 characters
    Given User has logged in using the credentials
    When  User is on Profile details screen
    And   User Click on edit icon
    And   User enter first & last name
      | First Name | Last Name |
      | Test       | 1234567890123456789012345678901      |
    And   User click on submit button
    Then  Validate unsuccessful message when last name limit exceed

 @TC-6659 @TC-1571
  Scenario: Validate the Profile Details screen
    Given User has logged in using credentials
    When User clicks on the profile button
    Then Verify if user is able to see Profile Details tab,Reset Password tab and Help and Support tab
    Then User clicks on the Profile Details Tab
    And Verify user is able to see all the information on the profile screen

 @TC-6660
  Scenario: Validate the Reset Password screen
    Given User has logged in using the credentials
    Then User clicks on the profile button
    Then User clicks on the Reset Password Tab
    And Validate the Reset Password Screen

@TC-6661
  Scenario: Validate the Help&Support screen
    Given User has logged in using the credentials
    Then User clicks on the profile button
    Then User clicks on the Help and Support Tab
    And Validate the Help and Support Screen

  @restname
  Scenario: Reset the name
    Given User has logged in using the credentials
    When  User is on Profile details screen
    And   User Click on edit icon
    And   User enter first & last name
      | First Name | Last Name |
      | name       |    Reset   |
    And   User click on submit button