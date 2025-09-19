package PageObjects.APIs;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import io.cucumber.datatable.DataTable;
import io.restassured.response.Response;
import io.restassured.specification.RequestSpecification;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.model.environment.EnvironmentSpecificConfiguration;
import net.thucydides.model.environment.SystemEnvironmentVariables;
import net.thucydides.model.util.EnvironmentVariables;
import okhttp3.*;
import org.apache.commons.io.IOUtils;
import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static io.restassured.RestAssured.given;

@EqualsAndHashCode(callSuper = true)
@Slf4j
@Data
public class ContractApiPageObject extends PageObject {

    private static final String CONTRACT_BASE_URL;
    private static final String TOKEN_ENDPOINT;
    private static final String FETCHINGUSERDETAILS_ENDPOINT;
    private static final String CRDS_CLIENTID;
    private static final String CRDS_CLIENTSECRET;
    private static final String JIGSAW_CLIENTID;
    private static final String JIGSAW_CLIENTSECRET;
    private static final String GRANT_TYPE;
    private static final String JIGSAW_ENDPOINT;
    private static final String FETCHINGUSERDETAILSBYMULTIPLEIDS_ENDPOINT;
    private static final String FETCHINGUSERDETAILSVIASEARCH_ENDPOINT;

    final OkHttpClient client = new OkHttpClient();
    Gson gson = new Gson();

    static{
        EnvironmentVariables environmentVariables = SystemEnvironmentVariables.createEnvironmentVariables();

        CONTRACT_BASE_URL = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("contract.base.url");

        TOKEN_ENDPOINT = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("token.endPoint");

        FETCHINGUSERDETAILS_ENDPOINT = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("fetchingUserDetails.endPoint");

        CRDS_CLIENTID = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("crds.client.id");

        CRDS_CLIENTSECRET = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("crds.client.secret");

        JIGSAW_CLIENTID = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("jigsaw.client.id");

        JIGSAW_CLIENTSECRET = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("jigsaw.client.secret");

        GRANT_TYPE = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("grant.type");

        JIGSAW_ENDPOINT = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("jigsaw.endpoint");

        FETCHINGUSERDETAILSBYMULTIPLEIDS_ENDPOINT = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("fetchingUserDetailsByMultipleIds.endPoint");

        FETCHINGUSERDETAILSVIASEARCH_ENDPOINT = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("fetchingUserDetailsViaSearch.endPoint");

    }

    public static String jsonToString(String jsonTxt){
        JSONObject jObj = new JSONObject(jsonTxt);
        return jObj.toString();
    }

    public static String jsonArrayToString(String jsonTxt){
        JSONArray jArray = new JSONArray(jsonTxt);
        return jArray.toString();
    }
    public static String getCookies() throws IOException {
        ObjectMapper objectMapper = new ObjectMapper();
        JsonNode jsonNode = objectMapper.readTree(new File("src/test/java/resources/cookies.json"));
        return jsonNode.get("Cookies").toString();
    }

    public  RequestBody getAPIBody(String jsonPath) throws IOException {
        MediaType mediaType = MediaType.get("application/json");
        if(jsonPath.startsWith("src/")) {
            InputStream is = Files.newInputStream(Paths.get(jsonPath));
            String jsonTxt = IOUtils.toString(is, StandardCharsets.UTF_8);
            String jsonData = jsonToString(jsonTxt);
            return RequestBody.create(jsonData, mediaType);
        }
        else {
            String jsonData = "{documentVersionId: \""+jsonPath+"\"}";
            return RequestBody.create(jsonData, mediaType);
        }
    }

    public  RequestBody getAPIArrayBody(String jsonPath) throws IOException {
            MediaType mediaType = MediaType.get("application/json");
            InputStream is = Files.newInputStream(Paths.get(jsonPath));
            String jsonTxt = IOUtils.toString(is, StandardCharsets.UTF_8);
            String jsonData = jsonArrayToString(jsonTxt);
            return RequestBody.create(jsonData, mediaType);
    }

    public String getToken(String env){
        Response response = null;
        switch (env.toUpperCase()) {
            case "CRDS" :
                response = given()
                        .header("Content-Type", "application/x-www-form-urlencoded")
                        .formParam("client_id", CRDS_CLIENTID)
                        .formParam("client_secret", CRDS_CLIENTSECRET)
                        .formParam("grant_type", GRANT_TYPE)
                        .when()
                        .post(CONTRACT_BASE_URL+TOKEN_ENDPOINT);
                response.then().statusCode(200);
                break;

            case "JIGSAW" :
                response = given()
                        .header("Content-Type", "application/x-www-form-urlencoded")
                        .formParam("client_id", JIGSAW_CLIENTID)
                        .formParam("client_secret", JIGSAW_CLIENTSECRET)
                        .formParam("grant_type", GRANT_TYPE)
                        .when()
                        .post(CONTRACT_BASE_URL+TOKEN_ENDPOINT);
                response.then().statusCode(200);
                break;
        }

        return response.jsonPath().getString("access_token");
    }

    public Response fetchUserFromEmail(String email, String env) throws IOException {
        Response response;
        RequestSpecification request;
        String token = getToken(env);
        System.out.println("My Token:- " + token);
        request = given()
                .formParam("emailId", email)
                .baseUri(CONTRACT_BASE_URL+FETCHINGUSERDETAILS_ENDPOINT)
                .header("Content-Type", "application/json")
                .header("Authorization", "Bearer " + token);

        response = request.when().get();
        System.out.println("Response Body:");
        System.out.println(response.asPrettyString());
        return response;
    }

    public Response fetchUserFromJigsaw(String env) throws IOException {
        Response response;
        RequestSpecification request;
        String token = getToken(env);
        System.out.println("My Token:- " + token);
        Map<String, Object> dataRequest = new HashMap<>();
        dataRequest.put("query", "SELECT lei,osttra_lei_name FROM CustomerReferenceData.gleifLeiDataView");
        dataRequest.put("pageSize", 30);

        // 2. Create the main request body Map
        Map<String, Object> requestBody = new HashMap<>();
        requestBody.put("dataRequest", dataRequest);
        request = given()
                .baseUri(CONTRACT_BASE_URL+JIGSAW_ENDPOINT)
                .header("Content-Type", "application/json")
                .header("Authorization", "Bearer " + token)
                .body(requestBody);

        response = request.when().post();
        System.out.println("Response Body:");
        System.out.println(response.asPrettyString());
        return response;
    }

    public Response fetchUserFromId(String id, String env) throws IOException {
        Response response;
        RequestSpecification request;
        String token = getToken(env);
        System.out.println("My Token:- " + token);
        request = given()
                .formParam("id", id)
                .baseUri(CONTRACT_BASE_URL+FETCHINGUSERDETAILS_ENDPOINT)
                .header("Content-Type", "application/json")
                .header("Authorization", "Bearer " + token);

        response = request.when().get();
        System.out.println("Response Body:");
        System.out.println(response.asPrettyString());
        return response;
    }

    public Response fetchUserFromIds(String env, List<String> ids) throws IOException {
        Response response;
        RequestSpecification request;
        String token = getToken(env);
        request = given()
                .baseUri(CONTRACT_BASE_URL + FETCHINGUSERDETAILSBYMULTIPLEIDS_ENDPOINT)
                .header("Authorization", "Bearer " + token);

        for (String id : ids) {
            request.formParam("id", id);
        }

        response = request.when().get();
        System.out.println("My Token:- " + token);
        System.out.println("Response Body:");
        System.out.println(response.asPrettyString());
        return response;
    }

    public Response fetchUserFromListingFilter(String emailFilter, String env) throws IOException {
        Response response;
        RequestSpecification request;
        String token = getToken(env);

        Map<String, Object> requestBody = new HashMap<>();
        requestBody.put("page", 0);
        requestBody.put("pageSize", 25);
        requestBody.put("sortBy", "");
        requestBody.put("sortOrder", "");
        Map<String, Object> filterModelMap = new HashMap<>();
        Map<String, Object> emailIdMap = new HashMap<>();
        Map<String, String> conditionMap = new HashMap<>();
        conditionMap.put("type", "contains");
        conditionMap.put("filter", emailFilter);
        List<Map<String, String>> conditionsList = Arrays.asList(conditionMap);
        emailIdMap.put("conditions", conditionsList);
        emailIdMap.put("operator", "AND");
        filterModelMap.put("emailId", emailIdMap);
        requestBody.put("filterModel", filterModelMap);

        request = given()
                .baseUri(CONTRACT_BASE_URL + FETCHINGUSERDETAILSVIASEARCH_ENDPOINT)
                .header("Authorization", "Bearer " + token)
                .header("Content-Type", "application/json")
                .header("x-apigee-request-id", "1234")
                .body(requestBody);
        System.out.println("Base URI: " + CONTRACT_BASE_URL + FETCHINGUSERDETAILSVIASEARCH_ENDPOINT);
        response = request.when().post();
        System.out.println("My Token:- " + token);
        System.out.println("Response Body:");
        System.out.println(response.asPrettyString());
        return response;
    }


}


