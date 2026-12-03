@AuthScopeTemplates @Regression @MRs
@US=DMGS-10353

Feature: Create New Authorisation Scope Template

  Background:
    Given User navigates to screen "Authorisation scope templates" under menu "Groups & templates"
    Then User verifies the screen header is "Authorisation scope templates"
    And User validates Authorisation scope templates listing screen elements
      | Heading                       | Sub heading                               |
      | Authorisation scope templates | Showing all authorisation scope templates |

  @DMGS-10353 @CreateNewAuthScopeTemplate
  Scenario: Create, configure currencies, and submit an authorisation scope template
    When User clicks on Create Template button
    Then User validates Create Auth scope template screen is displayed
      | Heading             |
      | Auth scope template |
    When User enters template name on create screen
      | Template Name |
      | TestFixed2   |
    And User selects Asset Class, Product Family, Product on template screen
      | Asset Class | Product Family | Product                 |
      | FX          | Exotic Options | Single Barrier Digital  |
    And Click on + Add currencies on template screen
    And Click on + Add currencies on popup
    And User searches and selects currencies on template screen
      | AOA           |
      | ARS           |
      | AUD           |
      | BBD           |
    And User clicks on Save button on currencies popup
    And User clicks on Add Auth Line on template screen
    And User selects attributes for "FX Exotic Options Single Barrier Digital" on template screen
      | Exercise Style | Touch Direction | Contract Type | Barrier Style | Barrier Type |
      | European       | Up              | Call          | European      | Up-and-In    |
    And User enters Tenor details for authorisation line on template screen
      | Tenor Value | Tenor Unit    |
      | 10          | Calendar Days |
    Then User clicks on Submit button
    And User validates the message
      | Auth scope template saved successfully |
