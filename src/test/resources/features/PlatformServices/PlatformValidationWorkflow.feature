@Regression @PlatformServicesRemoved
@US=DMGS-3566 @US=DMGS-3557

Feature: Validations that Platform services option is removed

  @TC-7487 @TC-7488 @TC-7489 @TC-7494 @TC-7495 @TC-7496
  Scenario:User is able to reach Parent Organisations Page
    Given User is on the Dashboard
    When User clicks on Menu bar on Dashboard
    Then User validates Platform Services is not visible