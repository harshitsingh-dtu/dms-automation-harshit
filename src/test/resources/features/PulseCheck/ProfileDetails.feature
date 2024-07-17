@document_type=4-way
@ProfileDetails @PulseCheck
Feature: Validation of Profile Details edit functionality
  Scenario: Verify User is able to update their Profile Details & successful notification
    Given User has logged in using the credentials
    When  User is on Profile details screen
    And   User Click on edit icon
    And   User enter first & last name
      | First Name | Last Name |
      | test       | User      |
    And   User click on submit button
    Then  Validate successful message & updated name



  Scenario: Verify error message if there is no change found
    Given User has logged in using the credentials
    When  User is on Profile details screen
    And   User Click on edit icon
    And   User enter first & last name
      | First Name | Last Name |
      | test       | User      |
    And   User click on submit button
    Then  Validate unsuccessful message when no change found


  Scenario: Verify error message if first name have more then 30 characters
    Given User has logged in using the credentials
    When  User is on Profile details screen
    And   User Click on edit icon
    And   User enter first & last name
      | First Name | Last Name |
      | 1234567890123456789012345678901       | User      |
    And   User click on submit button
    Then  Validate unsuccessful message when first name limit exceed

  Scenario: Verify error message if last name have more then 30 characters
    Given User has logged in using the credentials
    When  User is on Profile details screen
    And   User Click on edit icon
    And   User enter first & last name
      | First Name | Last Name |
      | Test       | 1234567890123456789012345678901      |
    And   User click on submit button
    Then  Validate unsuccessful message when last name limit exceed
