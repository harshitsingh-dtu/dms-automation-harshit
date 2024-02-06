#@smoke
@DMS_PHASE2
Feature: Validation of User Management phase 2 Edit details
  Background: User reaches User Management Edit details
    Given User is on User Management Edit Details screen
      |users|
      |test user10|
  Scenario: Validation of Doc type filter on User Management Edit details
    Then Under the Added LEIs & Org type listing section, Doc type Filter, to get the list of LEI Org type that exists under the doc type

  Scenario: Validation of Doc type select dropdown on User Management Edit details
    Then Under the LEIs & Org type section, Doc type select Dropdown

  Scenario: Validation of Doc type column on User Management Edit details
    Then  Under the Added LEIs & Org type listing section, Doc type Column, mentioning which doc type the corresponding LEI Org type belongs to


