package PageObjects.APIs;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;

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

@Slf4j
@Data
public class ApiIntegrationPageObject {

    private static final String WEB_HOST;
    private static final String REST_HOST;
    private static final String CREATE_DOCUMENT;
    private static final String GET_DOCUMENT;
    private static final String DELETE_DOCUMENT;
    private static final String AUTH_Token_API;
    private static final String USER_ROLES;
    private static final String GET_DOC_VERSIONID;
    private static final String USERID;

    final OkHttpClient client = new OkHttpClient();
    Gson gson = new Gson();
    static{
        EnvironmentVariables environmentVariables = SystemEnvironmentVariables.createEnvironmentVariables();

        WEB_HOST = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("webdriver.base.url");

        REST_HOST = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("api.base.url");

        USERID = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("userID");

        USER_ROLES = EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("api.userRoles");

        AUTH_Token_API = REST_HOST+ EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("authTokenAPI");

        CREATE_DOCUMENT = WEB_HOST + EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("createDocument");

        GET_DOCUMENT = REST_HOST + EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("DocumentVersionId");

        DELETE_DOCUMENT = WEB_HOST + EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("deleteDocument");

        GET_DOC_VERSIONID = REST_HOST + EnvironmentSpecificConfiguration.from(environmentVariables)
                .getProperty("DocumentVersionId");

    }

    public static String jsonToString(String jsonTxt){
        JSONObject jObj = new JSONObject(jsonTxt);
        return jObj.toString();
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

    public String  generateAuthToken() throws IOException {

            Request request = new Request.Builder()
                    .url(AUTH_Token_API)
                    .post(getAPIBody("src/test/java/resources/AuthTokenGeneration.json"))
                    .addHeader("Content-Type", "application/json")  // Add another header
                    .addHeader("Userroles", USER_ROLES)
                    .addHeader("Cookie", getCookies())
                    .build();

            Response response = client.newCall(request).execute();

            //Reading json response
            AuthTokenPOJO AuthToken = gson.fromJson(response.body().string(), AuthTokenPOJO.class);
            return AuthToken.getAuthToken();
    }

    public Response createDocumentAPIcall(DataTable jsonPath) throws IOException {
        List<String> json = jsonPath.asList(String.class);
        String jsonPathValue= json.get(1);

        Request request = new Request.Builder()
                .url(CREATE_DOCUMENT)
                .post(getAPIBody(jsonPathValue))
                .addHeader("Authorization", "Bearer "+generateAuthToken())  // Add header
                .addHeader("Content-Type", "application/json")  // Add another header
                .addHeader("Userroles", USER_ROLES)
                .addHeader("Cookie", getCookies())
                .build();

        return client.newCall(request).execute();
    }

    //Need to check the feasibility
    public Response getDocumentAPIcall(DataTable docVersionID) throws IOException {
        List<String> json = docVersionID.asList(String.class);
        String jsonPathValue= json.get(1);

        Request request = new Request.Builder()
                .url(GET_DOC_VERSIONID)
                .post(getAPIBody(jsonPathValue))
                .addHeader("Authorization", generateAuthToken())  // Add header
                .addHeader("Content-Type", "application/json")  // Add another header
                .addHeader("Userroles", USER_ROLES)
                .addHeader("Cookie", getCookies())
                .build();

        return client.newCall(request).execute();
    }

    public Response deleteDocumentAPIcall(String docID,String docVersionID) throws IOException {
        try {
            System.out.println("Inside delete call");
            String url = DELETE_DOCUMENT+docID+"?versionId="+docVersionID+"&userId="+USERID;

            Request request = new Request.Builder()
                    .url(url)
                    .put(getAPIBody("src/test/java/resources/DocDeletionPut.json"))
                    .addHeader("Authorization", "Bearer "+generateAuthToken())  // Add header
                    .addHeader("Content-Type", "application/json")  // Add another header
                    .addHeader("Userroles", USER_ROLES)
                    .addHeader("Cookie", getCookies())
                    .build();

            return client.newCall(request).execute();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}


