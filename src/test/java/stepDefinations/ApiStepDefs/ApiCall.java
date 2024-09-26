package stepDefinations.ApiStepDefs;

import Mapper.API.ApiIntegrationMapper;
import PageObjects.APIs.ApiIntegrationPageObject;
import Utilities.DocumentMapping;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.io.IOException;
import java.util.List;

@Slf4j
public class ApiCall extends PageObject {
    ApiIntegrationMapper apiIntegration = new ApiIntegrationMapper();
    DocumentMapping fileObj = new DocumentMapping();

    @When("User creates a document through API")
    public void apiPostCall(DataTable table) throws IOException {
        apiIntegration.createDocPostCall(table);
    }
    @When("User gets the document details through API")
    public void apiGetCall(DataTable table) throws IOException {
        apiIntegration.getDocumentAPIcall(table);
    }
    @When("User deletes the document created through API")
    public void apiDeleteCall() throws IOException {
        apiIntegration.deleteDocumentAPIcall();
    }
    @When("User rights data into the file")
    public void writeDataIntoFile(List<String> testID) throws IOException {
        fileObj.writeConfigFile(testID);
        fileObj.readConfigFile();
    }
    @When("User adds immediate enforcement rules via API")
    public void immediateEnforcementRules() throws IOException {
        apiIntegration.immEnforcementRule();
    }
    @When("User adds General Terms via API")
    public void generalTerms() throws IOException {
        apiIntegration.generalTerms_4way();
    }
    @When("User adds LimitScope via API")
    public void addLimitScope() throws IOException {
        apiIntegration.LimitScope_4way();
    }
}