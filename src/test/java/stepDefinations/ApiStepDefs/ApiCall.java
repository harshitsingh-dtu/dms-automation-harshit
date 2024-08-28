package stepDefinations.ApiStepDefs;

import PageObjects.APIs.ApiIntegrationPageObject;
import Utilities.DocumentMapping;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.When;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;

import java.io.IOException;
import java.util.List;

@Slf4j
public class ApiCall extends PageObject {
    ApiIntegrationPageObject apiIntegration = new ApiIntegrationPageObject();
    DocumentMapping fileObj = new DocumentMapping();

    @When("User creates a document through API")
    public void apiPostCall() throws IOException {
        apiIntegration.createDocumentAPIcall();
    }
    @When("User gets the document details through API")
    public void apiGetCall() {
        apiIntegration.getDocumentAPIcall();
    }
    @When("User deletes the document through API")
    public void apiDeleteCall() throws IOException {
        apiIntegration.deleteDocumentAPIcall();
    }
    @When("User rights data into the file")
    public void writeDataIntoFile(List<String> testID) throws IOException {
        fileObj.writeConfigFile(testID);
        fileObj.readConfigFile();
    }
}