@smoke
@dmsphase2
@document_type=3-way


Feature: Verify User should be able to filter document listings through the user's email ID ( Graph QL Changes)

  @TC-2046
  Scenario: Validate User is able to set Last Updated By filter
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Last Updated By|

    @TC-2047
  Scenario: Validate Email format for Last Updated By filter
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Last Updated By|
    And User is able to see Valid Email Address for Last Updated By filter if is data present
      |Column Name|
      |Last Updated By|

#    Last Updated By and Value should be same
  @TC-2048
  Scenario: Validate Searched Email for Last Updated By filter
    Given User is on the all document screen
    When User Click on Column Selection button
    Then User will search for column and select it if it is not already selected and able to see Selected Column on all Document Screen
      |Column Name|
      |Last Updated By|
    And User is able to see Valid Email Address for Last Updated By filter if is data present
      |Column Name|
      |Last Updated By|
    And user will select user for Last Updated By filter
      |Last Updated By|
      |abheek.babel@ihsmarkit.com|
    Then User will able to see Correspondence result for selected value for Last Updated By filter
      |Column Name|value|
      |Last Updated By|abheek.babel@ihsmarkit.com|

#  Value should be same both place
  @TC-2112
  Scenario: Validate User able to set Query Block using Last Updated By filter
    Given User is on the all document screen
    And user clicks on the Add Edit query button, the query drawer will open
    When user enter the query name on the query drawer screen
      |query name|
      |automation_test|
    And User click on Add query block then Select Field dropdown is visible
    Then user select the field, the operator and value dropdown will become visible
      |field|
      |Last Updated By|
    And User will select operator and value
      |operator|value|
      |= |abheek.babel@ihsmarkit.com |
    Then User clicks on Apply, and reach the all documents listing screen
    And User is able to see Documents according to set Query Block
      |Column Name| value|
      |Last Updated By|abheek.babel@ihsmarkit.com|

