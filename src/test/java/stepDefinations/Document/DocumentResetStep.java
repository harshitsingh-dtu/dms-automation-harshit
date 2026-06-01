package stepDefinations.Document;

import PageObjects.Documents.DocumentResetPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import java.util.Map;

@Slf4j
public class DocumentResetStep extends PageObject {

    DocumentResetPageObject documentResetPageObject;

    @Given("User resets DN document")
    public void user_resets_dn_document(DataTable dataTable) {
        Map<String, String> data = dataTable.asMap(String.class, String.class);
        log.info("DN Reset triggered with data: {}", data);
        documentResetPageObject.resetDNDocument(
                data.get("docTypeId"),
                data.get("pbLeiId"),
                data.get("ebLeiId"),
                data.get("clientLeiId")
        );
    }

    @Given("User resets DF document")
    public void user_resets_df_document(DataTable dataTable) {
        Map<String, String> data = dataTable.asMap(String.class, String.class);
        log.info("DF Reset triggered with data: {}", data);
        documentResetPageObject.resetDFDocument(
                data.get("docTypeId"),
                data.get("pbLeiId"),
                data.get("ebLeiId")
        );
    }

    @Given("User resets 4Way document")
    public void user_resets_4way_document(DataTable dataTable) {
        Map<String, String> data = dataTable.asMap(String.class, String.class);
        log.info("4WAY Reset triggered with data: {}", data);
        documentResetPageObject.reset4WayDocument(
                data.get("docTypeId"),
                data.get("pb1LeiId"),
                data.get("pb2LeiId"),
                data.get("client1LeiId"),
                data.get("client2LeiId")
        );
    }
}