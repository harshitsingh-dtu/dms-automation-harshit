Feature: Org Management workflow depending upon permissions
  Scenario: Verify the view button
    Given user types in the email id
      |email id|
      |gydmfbsjoh@bear.com|
    And user types in the password and submit
      |password|
      |dummy_pass|
    And user profile is visible on the screen after successful login
    And User navigates to the organisation screen
    Then User is able to see view button