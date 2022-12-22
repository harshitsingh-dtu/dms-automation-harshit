package PageObjects;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;

import javax.swing.*;
import java.time.Duration;

public class ApprovalgroupCreatePageObject extends PageObject {

    Actions act=new Actions(getDriver());
    String groupname="Test_Auto";
    String organizationname="ORG 3";
    String LEIname="ORG 3";
    String orgtypename="PB";
    @FindBy(xpath = "//body/div/div/div/div/div/div/div/button[1]")
    private WebElementFacade createnew_btn;

    @FindBy(xpath = "//body/div/div/div/div/div/div/div/button[1]")
    private WebElementFacade next_btn;

    @FindBy(xpath = "/html[1]/body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[2]/div[2]/div[2]/div[2]/div[1]/div[1]/input[1]")
    private WebElementFacade organizationname_box;

    @FindBy(xpath = "//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[2]/div[2]/div[4]/div[2]/div[1]/div[1]")
    private WebElementFacade orgtype_box;

    @FindBy(xpath = "//*[@id=\"react-select-2-placeholder\"]")
    private WebElementFacade leiname_box;

    @FindBy(xpath = "//input[@placeholder='Enter group name']")
    private WebElementFacade groupname_box;
    public WebElementFacade getCreatenew_btn(){return createnew_btn;}
    public WebElementFacade getGroupname_box(){return groupname_box;}
    public WebElementFacade getOrganizationname_box(){return organizationname_box;}
    public WebElementFacade getLeiname_box(){return leiname_box;}
    public WebElementFacade getOrgtype_box(){return orgtype_box;}
    public WebElementFacade getNext_btn(){return next_btn;}
    public void clickcreatenew_btn(){
        createnew_btn.waitUntilClickable();
        createnew_btn.click();
    }
    public void user_fills_the_group_name(){
        groupname_box.waitUntilClickable();
        groupname_box.type(groupname);
    }
    public void user_fills_the_organization_name(){
        //organizationname_box.waitUntilClickable();
        organizationname_box.waitUntilClickable();
        act.moveToElement(organizationname_box).click().pause(Duration.ofSeconds(2)).sendKeys(organizationname).build().perform();
        organizationname_box.sendKeys(Keys.ARROW_DOWN,Keys.RETURN);
    }
    public void user_fills_the_leis() throws InterruptedException {
        leiname_box.waitUntilClickable();
        act.moveToElement(leiname_box).click().pause(Duration.ofSeconds(2)).sendKeys(LEIname,Keys.RETURN).build().perform();
        act.pause(Duration.ofSeconds(2));

    }
    public void user_fills_the_org_type(){
        orgtype_box.waitUntilClickable();
        act.moveToElement(orgtype_box).click().pause(Duration.ofSeconds(2)).sendKeys(orgtypename,Keys.RETURN).build().perform();
    }
    public void clicks_on_next(){
        next_btn.waitUntilClickable();
        next_btn.click();
    }
}
