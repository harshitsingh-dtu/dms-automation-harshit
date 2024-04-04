package PageObjects.DMS_Phase2;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;


@Slf4j
@Data
public class DMS1931_As_a_user_I_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject extends PageObject {


    @FindBy(xpath = "//div[text()='Contact/Specified offices']")
    private WebElementFacade ContactSpecifiedOffices_Text_on_GeneralTermTab;
    @FindBy(xpath = "//div[@class='info-container']")
    private WebElementFacade AllInfoFORDocument;


    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Prime Broker - 1']/following-sibling::div/div/div")
    private WebElementFacade Selectedpartyprimebroker1_text;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Prime Broker - 2']/following-sibling::div/div/div")
    private WebElementFacade Selectedpartyprimebroker2_text;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Executing Broker - 1']/following-sibling::div/div/div")
    private WebElementFacade SelectedpartyExecutingBroker1_text;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Client - 1']/following-sibling::div/div/div")
    private WebElementFacade SelectedpartyClient1text;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Client - 2']/following-sibling::div/div/div")
    private WebElementFacade SelectedpartyClient2text;

    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Client - 1']/following-sibling::div//div[@class='head-status scolor']")
    private WebElementFacade litestatusforClient1party;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Client - 2']/following-sibling::div//div[@class='head-status scolor']")
    private WebElementFacade litestatusforClient2party;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Prime Broker - 1']/following-sibling::div//div[@class='head-status scolor']")
    private WebElementFacade litestatusforprimebroker1party;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Prime Broker - 2']/following-sibling::div//div[@class='head-status scolor']")
    private WebElementFacade litestatusforprimebroker2party;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Executing Broker - 1']/following-sibling::div//div[@class='head-status scolor']")
    private WebElementFacade litestatusforExecutingbroker1party;

    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Client - 1']/following-sibling::div//div[text()='+ Add email id']")
    private WebElementFacade addemailbuttonforclient1party;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Client - 2']/following-sibling::div//div[text()='+ Add email id']")
    private WebElementFacade addemailbuttonforclient2party;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Prime Broker - 1']/following-sibling::div//div[text()='+ Add email id']")
    private WebElementFacade addemailbuttonforprimebroker1party;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Prime Broker - 2']/following-sibling::div//div[text()='+ Add email id']")
    private WebElementFacade addemailbuttonforprimebroker2party;
    @FindBy(xpath = "//div[@class='info-data lchild']//div[text()='Executing Broker - 1']/following-sibling::div//div[text()='+ Add email id']")
    private WebElementFacade addemailbuttonforExecutingbroker1party;

    @FindBy(xpath = "//div[text()='Client - 1']//span[text()='+ View Fund Details']")
    private WebElementFacade ViewDetailButton_FOR_Client1;
    @FindBy(xpath = "//div[text()='Client - 2']//span[text()='+ View Fund Details']")
    private WebElementFacade ViewDetailButton_FOR_Client2;




}
