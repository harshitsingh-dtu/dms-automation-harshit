package PageObjects;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.WebElementFacade;
import net.thucydides.core.pages.PageObject;

public class DocumentPageObject extends PageObject {
    @FindBy(xpath = "//*[@id=\"root\"]/div/div[1]/div[1]/div/div[1]/img[1]")
    private WebElementFacade menu_btn;
    @FindBy(xpath = "//*[@id=\"root\"]/div/div[1]/div[2]/div[2]/ul/li[4]/a/div[2]")
    private WebElementFacade document_tab;
    @FindBy(xpath = "//*[@id=\"root\"]/div/div[2]/div/div[2]/div/div[1]/div")
    private WebElementFacade document_text;

    public WebElementFacade getmenu_btn() {  return menu_btn; }
    public WebElementFacade getDocument_tab() {  return document_tab; }
    public WebElementFacade getDocument_text() {  return document_text; }

    public void checkMenuButton(){
        menu_btn.waitUntilClickable();
    }
    public void clickMenuButton(){
        menu_btn.click();
    }
    public void clickDocumentTab(){
        document_tab.click();
    }
    public void verifyDocumentText(){
        document_text.waitUntilVisible();
    }

}