Feature: Download and Extract Authorisation Scope Template to CSV Format

  Background:
    Given User navigates to screen "Authorisation scope templates" under menu "Groups & templates"
    Then User verifies the screen header is "Authorisation scope templates"
    And User validates Authorisation scope templates listing screen elements
      | Heading                       | Sub heading                               |
      | Authorisation scope templates | Showing all authorisation scope templates |

@DMGS-10373 @TC_01 @AuthScopeTemplate @AuditHistory
Scenario: Full Audit History - Verify what, when, how and who changed template contents in reverse chronological order
When User searches for the authorisation scope template
| Template Name |
| Test Create7   |
And User clicks on Audit icon for template in Action column
Then User validates Authorisation scope template audit history screen is displayed
And User validates the audit history details for template
| Template Name | Audit Event               | Updated By               | Event Changes     |
| Test Create7   | Update Auth Scope Template| automation.adminosttra05@yopmail.com | Auth Scope update |
And User verifies audit events are ordered in reverse chronological order


