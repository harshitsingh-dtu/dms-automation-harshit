@document_type=4-way @orgManagement @CRDS
@Regression @US=3620 @US=3283

Feature: Workflow of Organization Management Validation

  @TC-1353
   Scenario: Validate toggle button for ‘DN Push Notifications’ is added at orgnisation page
    Given User navigates to the organisation screen
    Then User validates DN Push Notification button on Organisation Screen
    Then User searches the Organisation
      |search_orgname|
      |3G Fund, L.P. |
#    Then User enable toggle button for DN Push Notification
#    Then User Disable toggle button for DN Push Notification

