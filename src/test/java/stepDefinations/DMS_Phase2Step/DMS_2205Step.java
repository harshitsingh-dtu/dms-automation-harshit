package stepDefinations.DMS_Phase2Step;

import PageObjects.DMS_PHASE2PageObject.DMS_2205PageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import org.junit.Assert;

@Slf4j
@Data

public class DMS_2205Step extends PageObject {

    DMS_2205PageObject dms2205PageObject;

    @And("Search document version id to check download button visibility")
    public void Search_document_version_id_to_check_download_button_visibility(){
        dms2205PageObject.searchDocumentVersionIdRandomly();
    }
    @Then("Download button should be visible under action column")
    public void Download_button_should_be_visible_under_action_column(){
        dms2205PageObject.getDownloadIcon_documentScreen().waitUntilVisible();
        Assert.assertTrue(dms2205PageObject.getDownloadIcon_documentScreen().isVisible());
        log.info("Download icon is visible on document listing screen");
    }
}
