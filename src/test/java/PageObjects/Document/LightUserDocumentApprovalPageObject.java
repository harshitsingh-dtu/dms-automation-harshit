package PageObjects.Document;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.interactions.Actions;

public class LightUserDocumentApprovalPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//*[text()='Select Prime Broker - 1']")
    private WebElementFacade selectPB1;
    public WebElementFacade getSelectPB1() {  return selectPB1; }
    public void clickParties(){}
}
