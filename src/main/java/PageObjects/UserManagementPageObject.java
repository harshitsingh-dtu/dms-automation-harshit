package PageObjects;

import base.BasePage;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;

public class UserManagementPageObject extends PageObject {
    PageObject pgobj;
    BasePage basePage;

    @FindBy(xpath="//body//div//div//div//div//div//div//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;

    @FindBy(xpath="/html[1]/body[1]/div[1]/div[1]/div[1]/div[2]/div[2]/ul[1]/li[2]/a[1]/div[2]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade usermanagement_btn;

    @FindBy(xpath="/html[1]/body[1]/div[1]/div[1]/div[2]/div[2]/div[2]/div[1]/div[1]/div[1]/input[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade search_added_Users;

    @FindBy(xpath="/html[1]/body[1]/div[1]/div[1]/div[2]/div[2]/div[2]/div[1]/div[2]/div[1]/div[1]/div[1]/input[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade filter_organization;

    @FindBy(xpath="/html[1]/body[1]/div[1]/div[1]/div[2]/div[2]/div[2]/div[1]/div[2]/div[2]/div[1]/div[1]/input[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade filter_roles;

    @FindBy(xpath="/html[1]/body[1]/div[1]/div[1]/div[2]/div[2]/div[2]/div[1]/div[2]/div[3]/div[1]/div[1]/input[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade filter_status;

    @FindBy(xpath="//tbody/tr[1]/td[6]/button[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade editDetails_btn;

    @FindBy(xpath="/html[1]/body[1]/div[1]/div[1]/div[2]/div[2]/div[3]/table[1]/tbody[1]/tr[1]/td[5]/div[1]/div[1]/label[1]/span[1]/span[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade status_btn;

    public WebElementFacade getnavigation_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return navigation_btn;
    }

    public WebElementFacade getusermanagement_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return usermanagement_btn;
    }

    public WebElementFacade getsearch_added_Users() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return search_added_Users;
    }

    public WebElementFacade getfilter_organization() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return filter_organization;
    }

    public WebElementFacade getfilter_roles() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return filter_roles;
    }

    public WebElementFacade getfilter_status() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return filter_status;
    }

    public WebElementFacade geteditDetails_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return editDetails_btn;
    }

    public WebElementFacade getstatus_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return status_btn;
    }


    public void navigateToUserManagement() throws InterruptedException {
        navigation_btn.waitUntilVisible();
        navigation_btn.click();
        usermanagement_btn.click();
    }
    public void organizationFilter() {
        filter_organization.waitUntilVisible();
        filter_organization.typeAndEnter("jpmc");
        //selectFromDropdown(filter_organization,"jpmc");
    }
    public void statusFilter(){
        filter_status.waitUntilVisible();
        filter_status.typeAndEnter("In-Active");
        //selectFromDropdown(filter_status,"In-Active");
    }

    public void rolesFilter(){
        filter_roles.waitUntilVisible();
        filter_roles.type("document");
        selectFromDropdown(filter_roles,"Document");
    }
    public void clickEditDeatils_btn() throws InterruptedException {
        editDetails_btn.waitUntilClickable();
        editDetails_btn.click();
    }
    public void searchUser(){
        search_added_Users.waitUntilVisible();
        typeInto(search_added_Users,"test1");
        waitFor(2000);
    }



}
