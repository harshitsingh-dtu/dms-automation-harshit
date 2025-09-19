package stepDefinations.ContractApi;

import PageObjects.APIs.ContractApiPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.When;
import io.restassured.response.Response;

import java.io.IOException;
import java.util.List;

public class ContractAPIStepdefs {
    ContractApiPageObject contractApiPageObject = new ContractApiPageObject();

    @When("The user is fetched from the email {string} from {string} environment")
    public void theUserIsFetchedFromTheEmail(String email, String env) throws IOException {
        Response response = contractApiPageObject.fetchUserFromEmail(email, env);

    }

    @When("User fetch lei from Customer Reference Data from {string} environment")
    public void userFetchLeiFromCustomerReferenceDataFromEnvironment(String env) throws IOException {
        Response response = contractApiPageObject.fetchUserFromJigsaw(env);
    }

    @When("The user is fetched from the id {string} from {string} environment")
    public void theUserIsFetchedFromTheIdFromEnvironment(String id, String env) throws IOException {
        Response response = contractApiPageObject.fetchUserFromId(id, env);
    }


    @When("The user is fetched from ids from {string} environment")
    public void theUserIsFetchedFromIdsFromEnvironment(String env, List<String> ids) throws IOException {
        Response response = contractApiPageObject.fetchUserFromIds(env, ids);
    }

    @When("The user is fetched by searching emailId {string} from {string} environment")
    public void theUserIsFetchedBySearchingEmailIdFilterFromEnvironment(String emailFilter, String env) throws IOException {
        Response response = contractApiPageObject.fetchUserFromListingFilter(emailFilter, env);
    }
}
