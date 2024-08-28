package PageObjects.APIs;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;
import io.restassured.http.ContentType;
import io.restassured.response.Response;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.model.environment.EnvironmentSpecificConfiguration;
import net.serenitybdd.rest.SerenityRest;
import net.thucydides.model.environment.SystemEnvironmentVariables;
import net.thucydides.model.util.EnvironmentVariables;
import okhttp3.*;
import org.apache.commons.io.IOUtils;
import org.json.JSONObject;
import org.junit.Assert;

@Slf4j
@Data
public class ApiIntegrationPageObject {

    private static final String REST_HOST;
    private static final String CREATE_DOCUMENT;
    private static final String GET_DOCUMENT;
    private static final String DELETE_DOCUMENT;
    private static final String GET_AUTH_TOKEN;

    static{
        EnvironmentVariables environmentVariables = SystemEnvironmentVariables.createEnvironmentVariables();

        REST_HOST = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("webdriver.base.url");

        CREATE_DOCUMENT = REST_HOST + EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("createDocument");

        GET_DOCUMENT = REST_HOST + EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("DocumentVersionId");

        DELETE_DOCUMENT = REST_HOST + EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("deleteDocument");

        GET_AUTH_TOKEN = REST_HOST + EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("AuthToken");

    }

    final OkHttpClient client = new OkHttpClient();
    Gson gson = new Gson();

    public static String jsonToString(String jsonTxt){
        JSONObject jObj = new JSONObject(jsonTxt);
        return jObj.toString();
    }

    public DocumentPOJO stringToJson(String respBody) {
        DocumentPOJO document = gson.fromJson(respBody, DocumentPOJO.class);
        return document;
    }

    public static String getCookies() throws IOException {
        ObjectMapper objectMapper = new ObjectMapper();
        JsonNode jsonNode = objectMapper.readTree(new File("src/test/java/resources/cookies.json"));
        return jsonNode.get("Cookies").toString();
    }

    public static Response generateAuthToken() throws IOException {

        InputStream is = Files.newInputStream(Paths.get("src/test/java/resources/AuthTokenGeneration.json"));
        String jsonTxt = IOUtils.toString(is, StandardCharsets.UTF_8);
        String jsonData = jsonToString(jsonTxt);
        if(REST_HOST.contains("odc-qa")) {
            return   SerenityRest.given()
                    .baseUri(GET_AUTH_TOKEN)
                    .accept(ContentType.JSON)
                    .header("Userroles", "APPROVAL_GROUPS.EDIT_OWN,CURRENCY_GROUP.VIEW_OWN,DOC_TEMPLATE.CREATE_OWN,USP_RIDER.EDIT_ALL,ORG.EDIT_LEI_ORG_TYPE_ALL,DOCUMENT.DOWNLOAD_ALL,ORG.VIEW_OWN,USP_RIDER.CREATE_ALL,APPROVAL_GROUPS.CREATE_OWN,CURRENCY_GROUP.EDIT_ALL,USER.EDIT_ALL,DOCUMENT.VIEW_ALL,PRODUCT_GROUP.EDIT_OWN,PRODUCT_GROUP.VIEW_OWN,DOCUMENT.CREATE_OWN,APPROVAL_GROUPS.CREATE_ALL,DOC_TEMPLATE.VIEW_OWN,DOC_TEMPLATE.EDIT_ALL,DOCUMENT.DOWNLOAD_OWN,APPROVAL_GROUPS.VIEW_ALL,USER.VIEW_OWN,PRODUCT_GROUP.VIEW_ALL,DOCUMENT.TERMINATE_OWN,DOCUMENT.EDIT_OWN,APPROVAL_GROUPS.EDIT_ALL,DOCUMENT.APPROVE/REJECT,PRODUCT_GROUP.CREATE_OWN,CURRENCY_GROUP.CREATE_OWN,DOCUMENT.CREATE_ALL,DOCUMENT.VIEW_OWN,CURRENCY_GROUP.EDIT_OWN,CURRENCY_GROUP.VIEW_ALL,ORG.VIEW_ALL,USER.EDIT_OWN,APPROVAL_GROUPS.VIEW_OWN,CURRENCY_GROUP.CREATE_ALL,PRODUCT_GROUP.EDIT_ALL,DOC_TEMPLATE.VIEW_ALL,PRODUCT_GROUP.CREATE_ALL,DOCUMENT.EDIT_ALL,USER.VIEW_ALL,USP_RIDER.VIEW_ALL,DOC_TEMPLATE.EDIT_OWN,DOC_TEMPLATE.CREATE_ALL")
                    .header("Cookie", getCookies())
                    .body(jsonData).log().all()
                    .post();
        }
        else {
            return  SerenityRest.given()
                    .baseUri(GET_AUTH_TOKEN)
                    .accept(ContentType.JSON)
                    .header("Cookie", getCookies())
                    .body(jsonData).log().all()
                    .post();
        }


//        String url ="https://odc-qa-docs-osttra.traianaops.luminatesec.com/api/platform/auth/v1/login";
//        MediaType mediaType = MediaType.get("application/json");
//        InputStream is = Files.newInputStream(Paths.get("src/test/java/resources/AuthTokenGeneration.json"));
//        String jsonTxt = IOUtils.toString(is, StandardCharsets.UTF_8);
//        String jsonData = jsonToString(jsonTxt);
//        RequestBody body = RequestBody.create(jsonData, mediaType);
//
//        Request request = new Request.Builder()
//                .url(url)
//                .post(body)
//                .addHeader("Content-Type", "application/json")  // Add another header
//                .addHeader("Userroles", "APPROVAL_GROUPS.EDIT_OWN,CURRENCY_GROUP.VIEW_OWN,DOC_TEMPLATE.CREATE_OWN,USP_RIDER.EDIT_ALL,ORG.EDIT_LEI_ORG_TYPE_ALL,DOCUMENT.DOWNLOAD_ALL,ORG.VIEW_OWN,USP_RIDER.CREATE_ALL,APPROVAL_GROUPS.CREATE_OWN,CURRENCY_GROUP.EDIT_ALL,USER.EDIT_ALL,DOCUMENT.VIEW_ALL,PRODUCT_GROUP.EDIT_OWN,PRODUCT_GROUP.VIEW_OWN,DOCUMENT.CREATE_OWN,APPROVAL_GROUPS.CREATE_ALL,DOC_TEMPLATE.VIEW_OWN,DOC_TEMPLATE.EDIT_ALL,DOCUMENT.DOWNLOAD_OWN,APPROVAL_GROUPS.VIEW_ALL,USER.VIEW_OWN,PRODUCT_GROUP.VIEW_ALL,DOCUMENT.TERMINATE_OWN,DOCUMENT.EDIT_OWN,APPROVAL_GROUPS.EDIT_ALL,DOCUMENT.APPROVE/REJECT,PRODUCT_GROUP.CREATE_OWN,CURRENCY_GROUP.CREATE_OWN,DOCUMENT.CREATE_ALL,DOCUMENT.VIEW_OWN,CURRENCY_GROUP.EDIT_OWN,CURRENCY_GROUP.VIEW_ALL,ORG.VIEW_ALL,USER.EDIT_OWN,APPROVAL_GROUPS.VIEW_OWN,CURRENCY_GROUP.CREATE_ALL,PRODUCT_GROUP.EDIT_ALL,DOC_TEMPLATE.VIEW_ALL,PRODUCT_GROUP.CREATE_ALL,DOCUMENT.EDIT_ALL,USER.VIEW_ALL,USP_RIDER.VIEW_ALL,DOC_TEMPLATE.EDIT_OWN,DOC_TEMPLATE.CREATE_ALL")
//                .addHeader("Cookie", getCookies())
//                .build();
//
//        Call call = client.newCall(request);
//        Response response = call.execute();
//        String authToken = response.body().string();
//        Assert.assertEquals(200,response.code());
//
//        //Reading json response
//        AuthTokenPOJO AuthToken = gson.fromJson(authToken, AuthTokenPOJO.class);
//        return AuthToken.getAuthToken();
    }

    public void createDocumentAPIcall() throws IOException {
//        String url = System.getProperty("webdriver.base.url") +"api/document/v1/document?versionId=";
//        String url ="https://odc-qa-docs-osttra.traianaops.luminatesec.com/api/document/v1/document?versionId=";
       Response resp = generateAuthToken();
        System.out.println("AuthToken is "+ resp.body().asString());

//         MediaType mediaType = MediaType.get("application/json");
//        InputStream is = Files.newInputStream(Paths.get("src/test/java/resources/DocCreationPost.json"));
//        String jsonTxt = IOUtils.toString(is, StandardCharsets.UTF_8);
//        String jsonData = jsonToString(jsonTxt);
//        RequestBody body = RequestBody.create(jsonData, mediaType);
//
//        Request request = new Request.Builder()
//                .url(url)
//                .post(body)
//                .addHeader("Authorization", "Bearer "+generateAuthToken())  // Add header
//                .addHeader("Content-Type", "application/json")  // Add another header
//                .addHeader("Userroles", "APPROVAL_GROUPS.EDIT_OWN,CURRENCY_GROUP.VIEW_OWN,DOC_TEMPLATE.CREATE_OWN,USP_RIDER.EDIT_ALL,ORG.EDIT_LEI_ORG_TYPE_ALL,DOCUMENT.DOWNLOAD_ALL,ORG.VIEW_OWN,USP_RIDER.CREATE_ALL,APPROVAL_GROUPS.CREATE_OWN,CURRENCY_GROUP.EDIT_ALL,USER.EDIT_ALL,DOCUMENT.VIEW_ALL,PRODUCT_GROUP.EDIT_OWN,PRODUCT_GROUP.VIEW_OWN,DOCUMENT.CREATE_OWN,APPROVAL_GROUPS.CREATE_ALL,DOC_TEMPLATE.VIEW_OWN,DOC_TEMPLATE.EDIT_ALL,DOCUMENT.DOWNLOAD_OWN,APPROVAL_GROUPS.VIEW_ALL,USER.VIEW_OWN,PRODUCT_GROUP.VIEW_ALL,DOCUMENT.TERMINATE_OWN,DOCUMENT.EDIT_OWN,APPROVAL_GROUPS.EDIT_ALL,DOCUMENT.APPROVE/REJECT,PRODUCT_GROUP.CREATE_OWN,CURRENCY_GROUP.CREATE_OWN,DOCUMENT.CREATE_ALL,DOCUMENT.VIEW_OWN,CURRENCY_GROUP.EDIT_OWN,CURRENCY_GROUP.VIEW_ALL,ORG.VIEW_ALL,USER.EDIT_OWN,APPROVAL_GROUPS.VIEW_OWN,CURRENCY_GROUP.CREATE_ALL,PRODUCT_GROUP.EDIT_ALL,DOC_TEMPLATE.VIEW_ALL,PRODUCT_GROUP.CREATE_ALL,DOCUMENT.EDIT_ALL,USER.VIEW_ALL,USP_RIDER.VIEW_ALL,DOC_TEMPLATE.EDIT_OWN,DOC_TEMPLATE.CREATE_ALL")
//                .addHeader("Cookie", getCookies())
//                .build();
//
//        Call call = client.newCall(request);
//        Response response = call.execute();
//        String respBody = response.body().string();
//        System.out.println("Response body is" + respBody);
//        Assert.assertEquals(201,response.code());
//
//        //Reading json response
//        DocumentPOJO docData= stringToJson(respBody);
//        System.out.println("Document version is" + docData.getDocumentVersionId());
//        System.out.println("Document version is" + docData.getDocumentId());
    }
    public void getDocumentAPIcall() {
//        try {
//            System.out.println("Inside get call");
//        String url = System.getProperty("webdriver.base.url") +"api/document/v1/document/"+"DOCID"+"";
//            String url = "https://odc-qa-docs-osttra.traianaops.luminatesec.com/document/edit/5d2643ae-b77d-418a-a5a9-4fb81787ed1d/483c35c7-788d-4043-ba1d-6d9f212bc357";
//
//            Request request = new Request.Builder()
//                    .url(url)
//                    .addHeader("Authorization", "Bearer "+generateAuthToken())  // Add header
//                    .addHeader("Content-Type", "application/json")  // Add another header
//                    .addHeader("Userroles", "APPROVAL_GROUPS.EDIT_OWN,CURRENCY_GROUP.VIEW_OWN,DOC_TEMPLATE.CREATE_OWN,USP_RIDER.EDIT_ALL,ORG.EDIT_LEI_ORG_TYPE_ALL,DOCUMENT.DOWNLOAD_ALL,ORG.VIEW_OWN,USP_RIDER.CREATE_ALL,APPROVAL_GROUPS.CREATE_OWN,CURRENCY_GROUP.EDIT_ALL,USER.EDIT_ALL,DOCUMENT.VIEW_ALL,PRODUCT_GROUP.EDIT_OWN,PRODUCT_GROUP.VIEW_OWN,DOCUMENT.CREATE_OWN,APPROVAL_GROUPS.CREATE_ALL,DOC_TEMPLATE.VIEW_OWN,DOC_TEMPLATE.EDIT_ALL,DOCUMENT.DOWNLOAD_OWN,APPROVAL_GROUPS.VIEW_ALL,USER.VIEW_OWN,PRODUCT_GROUP.VIEW_ALL,DOCUMENT.TERMINATE_OWN,DOCUMENT.EDIT_OWN,APPROVAL_GROUPS.EDIT_ALL,DOCUMENT.APPROVE/REJECT,PRODUCT_GROUP.CREATE_OWN,CURRENCY_GROUP.CREATE_OWN,DOCUMENT.CREATE_ALL,DOCUMENT.VIEW_OWN,CURRENCY_GROUP.EDIT_OWN,CURRENCY_GROUP.VIEW_ALL,ORG.VIEW_ALL,USER.EDIT_OWN,APPROVAL_GROUPS.VIEW_OWN,CURRENCY_GROUP.CREATE_ALL,PRODUCT_GROUP.EDIT_ALL,DOC_TEMPLATE.VIEW_ALL,PRODUCT_GROUP.CREATE_ALL,DOCUMENT.EDIT_ALL,USER.VIEW_ALL,USP_RIDER.VIEW_ALL,DOC_TEMPLATE.EDIT_OWN,DOC_TEMPLATE.CREATE_ALL")
//                    .addHeader("Cookie", getCookies())
//                    .build();
//
//            Call call = client.newCall(request);
//            Response response = call.execute();
//            System.out.println("Response" + response.body());
//            System.out.println("Response Code is" + response.code());
//            Assert.assertEquals(200,response.code() );
//        } catch (IOException e) {
//            throw new RuntimeException(e);
//        }
    }
    public void deleteDocumentAPIcall() throws IOException {
//        try {
//            System.out.println("Inside delete call");
////        String url = System.getProperty("webdriver.base.url") +"api/document/v1/document/"+"DOCID"+"";
//            String url = "https://odc-qa-docs-osttra.traianaops.luminatesec.com/api/document/v1/document/96922401-319d-4783-99b3-9095092eb3e9?versionId=51f276ea-76d1-43b1-a16a-78ea9c30c09f&userId=531cb49b-df01-4138-90ce-3f9d57f821bf";
//            MediaType mediaType = MediaType.get("application/json");
//
//            InputStream is = Files.newInputStream(Paths.get("src/test/java/resources/DocCreationPut.json"));
//            String jsonTxt = IOUtils.toString(is, StandardCharsets.UTF_8);
//            String jsonData = jsonToString(jsonTxt);
//            RequestBody body = RequestBody.create(jsonData, mediaType);
//
//            Request request = new Request.Builder()
//                    .url(url)
//                    .put(body)
//                    .addHeader("Authorization", "Bearer "+generateAuthToken())  // Add header
//                    .addHeader("Content-Type", "application/json")  // Add another header
//                    .addHeader("Userroles", "APPROVAL_GROUPS.EDIT_OWN,CURRENCY_GROUP.VIEW_OWN,DOC_TEMPLATE.CREATE_OWN,USP_RIDER.EDIT_ALL,ORG.EDIT_LEI_ORG_TYPE_ALL,DOCUMENT.DOWNLOAD_ALL,ORG.VIEW_OWN,USP_RIDER.CREATE_ALL,APPROVAL_GROUPS.CREATE_OWN,CURRENCY_GROUP.EDIT_ALL,USER.EDIT_ALL,DOCUMENT.VIEW_ALL,PRODUCT_GROUP.EDIT_OWN,PRODUCT_GROUP.VIEW_OWN,DOCUMENT.CREATE_OWN,APPROVAL_GROUPS.CREATE_ALL,DOC_TEMPLATE.VIEW_OWN,DOC_TEMPLATE.EDIT_ALL,DOCUMENT.DOWNLOAD_OWN,APPROVAL_GROUPS.VIEW_ALL,USER.VIEW_OWN,PRODUCT_GROUP.VIEW_ALL,DOCUMENT.TERMINATE_OWN,DOCUMENT.EDIT_OWN,APPROVAL_GROUPS.EDIT_ALL,DOCUMENT.APPROVE/REJECT,PRODUCT_GROUP.CREATE_OWN,CURRENCY_GROUP.CREATE_OWN,DOCUMENT.CREATE_ALL,DOCUMENT.VIEW_OWN,CURRENCY_GROUP.EDIT_OWN,CURRENCY_GROUP.VIEW_ALL,ORG.VIEW_ALL,USER.EDIT_OWN,APPROVAL_GROUPS.VIEW_OWN,CURRENCY_GROUP.CREATE_ALL,PRODUCT_GROUP.EDIT_ALL,DOC_TEMPLATE.VIEW_ALL,PRODUCT_GROUP.CREATE_ALL,DOCUMENT.EDIT_ALL,USER.VIEW_ALL,USP_RIDER.VIEW_ALL,DOC_TEMPLATE.EDIT_OWN,DOC_TEMPLATE.CREATE_ALL")
//                    .addHeader("Cookie", getCookies())
//                    .build();
//
//            Call call = client.newCall(request);
//            Response response = call.execute();
//            System.out.println("Response body is" + response.body().string());
//            Assert.assertEquals(200, response.code());
//        } catch (IOException e) {
//            throw new RuntimeException(e);
//        }
    }
}


