@DocumentFramework @Regression
@AssociatedDocCount

Feature: Associated Doc Count validation

@TC=6782 @TC=6783 @TC=6784 @TC=6785
  Scenario: Validate Associated Doc Count page, column values, search functionality
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name         |value             |
      |PB Name             |Osttra            |
      |EB Name             |3G Fund, L.P.     |
      |Lifecycle status    |Approved          |
  And User navigates to Associated Doc Count Column
  And User click on Associated Doc Count
  Then User validates Associated Doc Count pop-up
  And Validate the Components on Associated Doc Count Screen
  Then User validates the searching functionality
  And User validates Close button
  And User clicks on close button
  Then Validate User is on Document Framework Screen

@TC=6786 @TC=6788
  Scenario: Validate Associated DN button in DF preview and Framework Status
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name         |value             |
      |PB Name             |Osttra            |
      |EB Name             |3G Fund, L.P.     |
      |Lifecycle status    |Approved          |
    And User clicks on Preview of DF
    Then User validates the Associated DNs tab
    And User clicks on cross icon
    Then User validates the Framework status
    |Status|
    |Active|

@TC=6787 @TC=6825
  Scenario: Validate Associated DN button is visible on DF edit
    Given User is on Document Framework Page
    And user will select Column Values on Document Framework screen
      |Column Name         |value             |
      |PB Name             |Osttra            |
      |EB Name             |3G Fund, L.P.     |
      |Lifecycle status    |Approved          |
    And User Click on edit icon then submit button
    Then User validates the Associated DNs tab
    And User clicks on Next button
    Then User validates the Associated DNs tab
    And User clicks on Next button
    Then User validates the Associated DNs tab
    And User clicks on Cancel button
    Then user will select Column Values on Document Framework screen
      |Column Name         |value             |
      |PB Name             |Osttra            |
      |EB Name             |3G Fund, L.P.     |
      |Lifecycle status    |Draft          |
    And Validate Associated Doc count value
      |Doc Count Value|
      |0              |