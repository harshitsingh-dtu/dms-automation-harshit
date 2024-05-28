@992
Feature: Workflow for Notification Validations

  @smoke
  Scenario: User is able to check for notifications
    Given User will go to landing screen
    Then User will click on notifications icon
    Then User will be click on selected or view all notifications
    And User is able to verify the notification status