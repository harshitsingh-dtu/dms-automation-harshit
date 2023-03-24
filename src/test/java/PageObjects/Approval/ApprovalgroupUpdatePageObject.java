package PageObjects.Approval;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.assertj.core.api.AssertFactory;
import org.junit.Assert;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.util.List;
@Slf4j
@Data
public class ApprovalgroupUpdatePageObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//div[@class='header'][text()='Update approval Group']")
    private WebElementFacade updateapprocalgrp_txt;

    @FindBy(xpath = "//input[@placeholder='Search by Email id']")
    private WebElementFacade searchUser;
    String[] userstoAdd={"shashank.singhvi@ihsmarkit.com"};

    @FindBy(xpath = "//button[normalize-space()='Add']")
    private WebElementFacade useradd_btn;

    @FindBy(xpath = "//button[normalize-space()='Submit']")
    private WebElementFacade submit_btn;
    @FindBy(xpath = "//div[@class='ops-list']/p[text()='No Record Found']")
    private WebElementFacade norecordsfoundtxt;

    public void checkifonupdatescreen(){
        try {
            updateapprocalgrp_txt.waitUntilVisible();
            Assert.assertTrue(updateapprocalgrp_txt.isVisible());}
        catch (AssertionError e){
          log.error("Unable to verify whether on the update screen -->"+e);
          Assert.fail();
        }
    }

    public void searchandAddUsers(List<String> users){
        try {
            for (int user=1;user<users.size();user++){
                searchUser.waitUntilClickable();
                searchUser.clear();
                searchUser.click();
                searchUser.sendKeys(users.get(user), Keys.RETURN);

                if (useradd_btn.isPresent()){
                    useradd_btn.click();
                }
                else {
                    Assert.assertTrue(norecordsfoundtxt.isVisible());
                }

            }
        }catch (Exception e){
            log.error("Unable to add user -->"+e);
            Assert.fail();
        }

    }

    public void submitchanges()  {
        try {
            submit_btn.waitUntilClickable();
            submit_btn.click();
        }catch (Exception e){
            log.error("Unable to submit the changes-->"+e);
            Assert.fail();
        }

    }

}
