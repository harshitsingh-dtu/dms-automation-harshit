Feature: Contract API's

  Scenario: Retrieve user details using an Email
    When The user is fetched from the email "akshita.sharma2@osttra.com" from "CRDS" environment


  Scenario: Retrieve user details using an Id
    When The user is fetched from the id "1537aa08-f527-47ef-90c9-0e12d6f7a8c3" from "CRDS" environment


  Scenario: Fetch the user details via Search
    When The user is fetched by searching emailId "akshita.sharma2@osttra.com" from "CRDS" environment

  Scenario: Retrieve user details using multiple Ids
    When The user is fetched from ids from "CRDS" environment
      | userId                               |
      | "6d4f72cf-d5b5-4946-85bc-65ce8aaaf005" |
      | "dd8e17ee-6076-4284-8a4b-765d41aac5e1" |
      | "22f7aa6d-c42a-49ac-a075-73cf4e620547" |

  Scenario: Fetch User Details via jigsaw Api
    When User fetch lei from Customer Reference Data from "JIGSAW" environment