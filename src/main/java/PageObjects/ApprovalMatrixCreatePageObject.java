package PageObjects;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;

public class ApprovalMatrixCreatePageObject extends PageObject {

    Actions act=new Actions(getDriver());

    String organization="ORG 1";
    String LEI="ORG 1";
    String orgtype="EB";
    String doctype="4 Way";

    @FindBy(xpath = "//*[contains(text(),'Create new approval matrix')]")
    private WebElementFacade createnewapprovalmatrix_txt;
    @FindBy(xpath = "//*[contains(text(),'Organisation*')]")
    private WebElementFacade organization_filter_txt;
    @FindBy(xpath = "//body[1]/div[1]/div[3]/div[1]/div[2]/div[2]/div[2]/div[1]/div[2]/div[1]/div[1]")
    private WebElementFacade organization_filter;
    @FindBy(xpath = "//*[contains(text(),'LEIs*')]")
    private WebElementFacade LEI_filter_txt;
    @FindBy(xpath = "//div[@class='lp-copy-sel__input-container css-ackcql']")
    private WebElementFacade LEI_filter;
    @FindBy(xpath = "//*[contains(text(),'Org type*')]")
    private WebElementFacade orgtype_filter_txt;
    @FindBy(xpath = "//*[@id=\"root\"]/div[3]/div/div[2]/div[2]/div[2]/div[3]/div[2]/div/div")
    private WebElementFacade orgtype_filter;
    @FindBy(xpath = "//*[contains(text(),'Doc type*')]")
    private WebElementFacade doctype_filter_txt;
    @FindBy(xpath = "//body[1]/div[1]/div[3]/div[1]/div[2]/div[2]/div[2]/div[4]/div[2]/div[1]/div[1]")
    private WebElementFacade doctype_filter;
    @FindBy(xpath = "//button[normalize-space()='Next']")
    private WebElementFacade next_btn;
    @FindBy(xpath = "//button[normalize-space()='Cancel']")
    private WebElementFacade cancel_btn;

    public WebElementFacade getCreatenewapprovalmatrix_txt(){return createnewapprovalmatrix_txt;}
    public WebElementFacade getOrganization_filter_txt(){return organization_filter_txt;}
    public WebElementFacade getOrganization_filter(){return organization_filter;}
    public WebElementFacade getLEI_filter_txt(){return LEI_filter_txt;}
    public WebElementFacade getLEI_filter(){return LEI_filter;}
    public WebElementFacade getOrgtype_filter_txt(){return orgtype_filter_txt;}
    public WebElementFacade getOrgtype_filter(){return orgtype_filter;}
    public WebElementFacade getDoctype_filter_txt(){return doctype_filter_txt;}
    public WebElementFacade getDoctype_filter(){return doctype_filter;}
    public WebElementFacade getNext_btn(){return next_btn;}
    public WebElementFacade getCancel_btn(){return cancel_btn;}

    public void checkiforganizationfilter_and_type(){
        organization_filter_txt.isVisible();
        act.moveToElement(organization_filter).click().pause(Duration.ofSeconds(3)).sendKeys(organization).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
    }
    public void checkifLEIsfilter_and_type(){
        LEI_filter_txt.isVisible();
        act.moveToElement(LEI_filter).click().pause(Duration.ofSeconds(3)).sendKeys(LEI).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

    }
    public void checkifOrgtypefilter_and_type(){
        orgtype_filter_txt.isVisible();
        act.moveToElement(orgtype_filter).click().pause(Duration.ofSeconds(3)).sendKeys(orgtype).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

    }
    public void checkifDoctypefilter_and_type(){
        doctype_filter_txt.isVisible();
        act.moveToElement(doctype_filter).click().pause(Duration.ofSeconds(3)).sendKeys(doctype).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

    }
    public void checkifcancalbtn(){
        cancel_btn.isVisible();
    }
    public void checkifsubmitbtn(){
        next_btn.isVisible();
    }
    public void click_next_btn(){
        next_btn.waitUntilClickable();
        next_btn.click();
    }


}
