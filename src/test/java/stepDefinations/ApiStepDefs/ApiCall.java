package stepDefinations.ApiStepDefs;

import Mapper.API.ApiIntegrationMapper;
import PageObjects.APIs.ApiIntegrationPageObject;
import Utilities.DocumentMapping;
import io.cucumber.datatable.DataTable;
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
    public void apiDeleteCall(DataTable table) throws IOException {
        apiIntegration.deleteDocumentAPIcall(table);
    }
    @When("User rights data into the file")
    public void writeDataIntoFile(List<String> testID) throws IOException {
        fileObj.writeConfigFile(testID);
        fileObj.readConfigFile();
    }
}