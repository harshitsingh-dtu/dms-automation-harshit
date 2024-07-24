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



  Scenario: Verify is able to reset their Profile Details
    Given User has logged in using the credentials
    When  User is on Profile details screen
    And   User Click on edit icon
    And   User enter first & last name
      | First Name | Last Name |
      | Surbhi       | Singh      |
    And   User click on submit button
