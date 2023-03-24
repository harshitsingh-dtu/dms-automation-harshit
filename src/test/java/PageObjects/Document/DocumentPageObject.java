package PageObjects.Document;

import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.WebElementFacade;
import net.thucydides.core.pages.PageObject;
import org.junit.Assert;
import org.openqa.selenium.interactions.Actions;
@Slf4j
@Getter
@Setter
public class DocumentPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//div[@class='title']")
    private WebElementFacade title_text;
    @FindBy(xpath = "(//*[@class=\"pointer\"])[1]")
    private WebElementFacade menu_btn;
    @FindBy(xpath = "//div[normalize-space()='Document']")
    private WebElementFacade document_tab;
    @FindBy(xpath = "//*[text()='All documents']")
    private WebElementFacade allDocument_tab;
    @FindBy(xpath = "//*[text()='+Create new document']")
    private WebElementFacade document_text;

    public void checkTitle(){
        try {
            Assert.assertTrue(title_text.isVisible());
        }catch (Exception e){
            log.error("blghg"+e);
        }
    }
    public void clickMenuButton(){
        Assert.assertTrue(menu_btn.isVisible());
        menu_btn.waitUntilVisible().click();
    }
    public void clickDocumentTab(){
        try{
            Assert.assertTrue(document_tab.isVisible());
            document_tab.waitUntilVisible().click();
            Assert.assertTrue(allDocument_tab.isVisible());
            allDocument_tab.waitUntilClickable().click();
        }catch (Exception e){
            log.error("Unable to click document tab-->"+e);
            Assert.fail();
        }
    }
    public void verifyDocumentText(){
        Assert.assertTrue(document_text.isVisible());
    }
}