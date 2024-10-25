package Mapper.API;

import PageObjects.APIs.ApiIntegrationPageObject;
import PageObjects.APIs.DocumentPOJO;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.model.environment.EnvironmentSpecificConfiguration;
import net.thucydides.model.environment.SystemEnvironmentVariables;
import net.thucydides.model.util.EnvironmentVariables;
import okhttp3.*;
import org.apache.commons.io.IOUtils;
import org.json.JSONObject;
import org.junit.Assert;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;

@Slf4j
@Data
public class ApiIntegrationMapper {

    ApiIntegrationPageObject apiIntegration = new ApiIntegrationPageObject();
    Gson gson = new Gson();
    DocumentPOJO docData = new DocumentPOJO();

    public void createDocPostCall(DataTable table) throws IOException {
        Response response = apiIntegration.createDocumentAPIcall(table);
        //Converting the API response to Json
        docData= gson.fromJson(response.body().string(),DocumentPOJO.class);
        Assert.assertEquals(201,response.code());
    }

    public void createDFPostCall(DataTable table) throws IOException {
        Response response = apiIntegration.createDocumentFrameworkAPIcall(table);
        //Converting the API response to Json
        docData= gson.fromJson(response.body().string(),DocumentPOJO.class);
        Assert.assertEquals(201,response.code());
    }

    public void getDocumentAPIcall(DataTable table) throws IOException {
//        apiIntegration.getDocumentAPIcall(table);
//
//        //Converting the API response to Json
//        DocumentPOJO docData= gson.fromJson(response.body().string(),DocumentPOJO.class);
//        System.out.println("Document version is" + docData.getDocumentVersionId());
//        System.out.println("Document version is" + docData.getDocumentId());
//
//        Assert.assertEquals(200,response.code());

    }
    public void deleteDocumentAPIcall() throws IOException {
        Response response = apiIntegration.deleteDocumentAPIcall(docData.getDocumentId(),docData.getDocumentVersionId());

        //Converting the API response to Json
        Assert.assertEquals(200,response.code());
        Assert.assertEquals("Document Version Updated",response.body().string());
    }
    public void immEnforcementRule_4way() throws IOException {
        Response response = apiIntegration.immediateEnforcementRule_4way(docData.getDocumentId(),docData.getDocumentVersionId());
        Assert.assertEquals(200,response.code());
    }
    public void generalTerms_4way() throws IOException {
        Response response = apiIntegration.generalTerms_4way(docData.getDocumentId(),docData.getDocumentVersionId());
        Assert.assertEquals(200,response.code());
    }
    public void LimitScope_4way() throws IOException {
        Response response = apiIntegration.LimitScope_4way(docData.getDocumentId(),docData.getDocumentVersionId());
        Assert.assertEquals(200,response.code());
    }
    public void immEnforcementRule_DN() throws IOException {
        Response response = apiIntegration.immediateEnforcementRule_DN(docData.getDocumentId(),docData.getDocumentVersionId());
        Assert.assertEquals(200,response.code());
    }
    public void generalTerms_DN() throws IOException {
        Response response = apiIntegration.generalTerms_DN(docData.getDocumentId(),docData.getDocumentVersionId());
        Assert.assertEquals(200,response.code());
    }
}


