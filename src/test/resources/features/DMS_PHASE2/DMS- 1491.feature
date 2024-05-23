@smoke
@document_type=4-way
@document_type=3-way
@approval_group

Feature: Approval Group DocType UI Change

   @TC-1597
   Scenario: Validation of Doc type column on Approval Group Listing screen
     Given User is on Approval Group Screen
     Then Verify if user is on the approval group screen
     And User should be able to see all information on the approval group screen

   @TC-1718
   Scenario: Verify search functionality for DN doc type on Approval Group Listing screen
     Given User is on Approval Group Screen
     And User should be able to see all information on the approval group screen
     When User will select the Doc type
       | Doc Type |
       | DN |
     And Search for the approval group that belongs to DN Doc type then Corresponding approval group details should be visible
       | Group Name |
       | test_approval_group |

     @TC-1594
     Scenario: Validation of Doc type dropdown on Create new Approval Group screen
       Given User is on Create new Approval Group screen
       When User fills the Group name,Organization name,Doc type,LEI's,Org type
         | group name | organisation name   | doc type | LEI's          | org type |
         | SampleTest_23Feb  | CITIGROUP INC.      | 4 Way    | CITIGROUP INC. | PB |
       And Clicks on next
       Then User will redirected to the second screen

      @TC-1617
      Scenario: Verify Filtered item list for Doc type dropdown
        Given User is on Create new Approval Group screen
        When User enters the group name and organisation name
          | group name | organisation name |
          | SampleTest_24Feb  | CITIGROUP INC. |
        And User will click on the select Doc Type and see item list
          |filters|
          | 4 Way |
          |  DN   |

        @TC-1618 @TC-1722
        Scenario: Create new Approval group for Doc type - DN
          Given User is on Create new Approval Group screen
          When User fills the Group name,Organization name,Doc type,LEI's,Org type
            | group name | organisation name   | doc type | LEI's          | org type |
            | AutomationTest_23Feb  | CITIGROUP INC. | DN | CITIC Capital China Partners III, L.P. | EB |
          And Clicks on next
          Then User will redirected to the second screen and add user
            | Email Id |
            | aastha.agarwal@bluepi.in |
          And User will redirected to the approval group listing screen

        @TC-1721
        Scenario: Create new Approval group for Doc type DN- Unable to add user if mapping to LEI Org type does not exist
          Given User is on Create new Approval Group screen
          When User fills the Group name,Organization name,Doc type,LEI's,Org type
            | group name | organisation name   | doc type | LEI's          | org type |
            | AutomationTest_27Feb  | CITIGROUP INC. | DN | CITIC Capital China Partners III, L.P. | EB |
          And Clicks on next
          Then User will redirected to the second screen and search for user
            | Email Id |
            | harsh.kaushik@osttra.com |
          Then No Record found should be displayed

        @TC-1723
        Scenario: validate remove user functionality for Approval group (doc type DN)
          Given User is on Create new Approval Group screen
          When User fills the Group name,Organization name,Doc type,LEI's,Org type
            | group name | organisation name   | doc type | LEI's          | org type |
            | AutomationTest_1Mar  | CITIGROUP INC. | DN | CITIGROUP INC. | PB |
          And Clicks on next
          Then User will redirected to the second screen and add user
            | Email Id |
            | abheek.babel@ihsmarkit.com |
          And User will search for the approval group name and click update
            | Group Name |
            | AutomationTest_29Feb |
          Then User will be redirected to the update screen of the Approval group
          And Remove previously added user and Submit

        @TC-1724
        Scenario: verify no of user in Approval group when user LEI Org type mapping is removed (doc type DN)
          Given User is on Create new Approval Group screen
          When User fills the Group name,Organization name,Doc type,LEI's,Org type
            | group name | organisation name   | doc type | LEI's          | org type |
            | AutomationTest_4Mar  | CITIGROUP INC. | DN | CITIGROUP INC. | PB |
          And Clicks on next
          Then User will redirected to the second screen and add user
            | Email Id |
            | abheek.babel@ihsmarkit.com |
          And User will redirected to the approval group listing screen
          Then User will go to the User Onboarding Screen
          And User will search for Existing User
            |User|
            |abheek.babel@ihsmarkit.com|
          When User clicks on the Update Button
          Then User will click on the Doc Type filter for added LEI and select Doc type
            |Doc Type|
            | DN |
          And User will search for the LEI that belongs to DN
            |LEI Name|
            | CITIGROUP INC. |
          And User will search for the Org type under added LEI column
            |Org Type|
            | PB |
          And Clicks on remove icon and Submit
          Then User will go to the approval group listing screen
          And Search for the previously created approval group
            |Group Name|
            | AutomationTest_4Mar |
          Then User will be able to see no of users under the no of users column













