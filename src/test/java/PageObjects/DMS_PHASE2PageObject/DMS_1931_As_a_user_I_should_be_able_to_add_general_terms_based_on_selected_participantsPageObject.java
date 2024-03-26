package PageObjects.DMS_PHASE2PageObject;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.By;

@Data
@Slf4j
public class DMS_1931_As_a_user_I_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject extends PageObject {
    @FindBy(xpath = "//*[@placeholder='Select Doc type']")
    private WebElementFacade selectDocType;
    public void select_random_doctype(){
        try{
            selectDocType.waitUntilVisible();

        }catch (Exception e){
            log.info("Unable to select Document type-->"+e);
            Assert.fail();
        }
    }
    public void select_random_actingAs(){

    }
    public void select_random_parties(){

    }

}
