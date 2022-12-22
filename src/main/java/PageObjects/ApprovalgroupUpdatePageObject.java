package PageObjects;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Keys;

public class ApprovalgroupUpdatePageObject extends PageObject {
    @FindBy(xpath = "//*[@id=\"root\"]/div/div[2]/div/div[2]/div[1]")
    private WebElementFacade updateapprocalgrp_txt;

    @FindBy(xpath = "//input[@placeholder='Search by Email id']")
    private WebElementFacade searchUser;
    String[] userstoAdd={"test","dinesh@jpmc.in"};

    @FindBy(xpath = "//button[normalize-space()='Add']")
    private WebElementFacade useradd_btn;

    @FindBy(xpath = "//button[normalize-space()='Submit']")
    private WebElementFacade submit_btn;
    @FindBy(xpath = "//body//div//div//div//div//div//div//div//div//div//div//div//p")
    private WebElementFacade norecordsfoundtxt;

    public WebElementFacade getUpdateapprocalgrp_txt(){
        return updateapprocalgrp_txt;
    }
    public WebElementFacade getSearchUser(){return searchUser;}
    public WebElementFacade getUseradd_btn(){return useradd_btn;}
    public WebElementFacade getSubmit_btn(){return submit_btn;}
    public WebElementFacade getNorecordsfoundtxt(){return norecordsfoundtxt;}
    public void checkifonupdatescreen(){
        updateapprocalgrp_txt.waitUntilVisible();
        updateapprocalgrp_txt.shouldContainOnlyText("Update approval Group");
    }

    public void searchandAddUsers(){
        for (int user=0;user<userstoAdd.length;user++){
            searchUser.waitUntilClickable();
            searchUser.clear();
            searchUser.click();
            searchUser.sendKeys(userstoAdd[user], Keys.RETURN);
            //useradd_btn.waitUntilClickable();

            if (useradd_btn.isPresent()){
                useradd_btn.click();
            }
            else {
                norecordsfoundtxt.shouldBePresent();
                norecordsfoundtxt.shouldContainOnlyText("No Record Found");
            }

        }
    }

    public void submitchanges() throws InterruptedException {
        submit_btn.waitUntilClickable();
        submit_btn.click();
        //wait(3000);
    }
}
