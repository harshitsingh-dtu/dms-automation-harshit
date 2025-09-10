package stepDefinations.ContractApi;

import Utilities.ContractConfigReader;
import io.cucumber.java.en.When;
import io.restassured.response.Response;
import io.restassured.specification.RequestSpecification;
import net.serenitybdd.screenplay.actions.Switch;
import org.junit.runner.Request;

import static io.restassured.RestAssured.given;

public class ContractAPIStepdefs {


    public String getToken(String env){
        Response response = null;
        switch (env.toUpperCase()) {
            case "CRDS" :
                response = given()
                        .header("Content-Type", "application/x-www-form-urlencoded")
                        .formParam("client_id", ContractConfigReader.getProperty("crds.client.id"))
                        .formParam("client_secret", ContractConfigReader.getProperty("crds.client.secret"))
                        .formParam("grant_type", ContractConfigReader.getProperty("grant.type"))
                        .when()
                        .post(ContractConfigReader.getProperty("base.url")+ContractConfigReader.getProperty("token.endPoint"));
                response.then().statusCode(200);
                break;

            case "JIGSAW" :
                response = given()
                        .header("Content-Type", "application/x-www-form-urlencoded")
                        .formParam("client_id", ContractConfigReader.getProperty("jigsaw.client.id"))
                        .formParam("client_secret", ContractConfigReader.getProperty("jigsaw.client.secret"))
                        .formParam("grant_type", ContractConfigReader.getProperty("grant.type"))
                        .when()
                        .post(ContractConfigReader.getProperty("base.url")+ContractConfigReader.getProperty("token.endPoint"));
                response.then().statusCode(200);
                break;
        }

        return response.jsonPath().getString("access_token");
    }

    @When("The user is fetched from the email {string}")
    public void theUserIsFetchedFromTheEmail(String email) {
        Response response;
        RequestSpecification request;
        request = given()
                .baseUri(ContractConfigReader.getProperty("base.url")+ContractConfigReader.getProperty("fetchingUserDetails.endPoint")+"emailId="+email)
                .header("Content-Type", "application/json")
                .header("Authorization", "Bearer " + getToken("CRDS"));

        response = request.when().get();
        System.out.println("Response Body:");
        System.out.println(response.asPrettyString());
    }
}
