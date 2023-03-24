package stepDefinations.DocumentTemplateStep;

import PageObjects.Document.DocumentTemplateCreatePageObject;
import io.cucumber.java.en.And;
import net.serenitybdd.core.pages.PageObject;

public class DocumentTemplateSaveAsDraftPageStep extends PageObject {
    DocumentTemplateCreatePageObject documentTemplateCreatePageObject;
    @And("^User click Save As Draft for document template$")
    public void user_click_save_as_draft_for_document_template() throws Throwable {
    }
}
