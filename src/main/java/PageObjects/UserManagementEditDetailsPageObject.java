package PageObjects;

import base.BasePage;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Keys;

public class UserManagementEditDetailsPageObject extends PageObject {
    BasePage basePage;


    @FindBy(xpath ="/html[1]/body[1]/div[1]/div[1]/div[2]/div[2]/div[3]/table[1]/tbody[1]/tr[1]/td[6]/button[1]")
    private WebElementFacade editDetails_btn;

    @FindBy(xpath ="/html[1]/body[1]/div[1]/div[1]/div[2]/div[2]/div[3]/div[3]/div[1]/div[1]/div[1]/div[1]/input[1]")
    private WebElementFacade search_LEI;

    @FindBy(xpath ="html[1]/body[1]/div[1]/div[1]/div[2]/div[2]/div[3]/div[3]/div[1]/div[1]/div[2]/div[1]/div[1]/input[1]")
    private WebElementFacade search_orgType;

    @FindBy(xpath ="/html[1]/body[1]/div[1]/div[1]/div[2]/div[2]/div[1]/div[2]/div[1]/label[1]/span[1]/span[1]/input[1]")
    private WebElementFacade  active_btn;

    @FindBy(xpath ="//input[@id='mui-8']")
    private WebElementFacade  roleMapping;

    @FindBy(xpath ="//button[normalize-space()='Cancel']")
    private WebElementFacade   cancel_btn;

    @FindBy(xpath ="//button[normalize-space()='Submit']")
    private WebElementFacade   submit_btn;

    @FindBy(xpath ="//li[@id='mui-44-option-0']")
    private WebElementFacade   rolemappingDropbox;

    @FindBy(xpath ="//*[@id=\"root\"]/div/div[2]/div[2]/div[2]/div/div[1]/div[1]")
    private WebElementFacade firstName;

    @FindBy(xpath ="//*[@id=\"root\"]/div/div[2]/div[2]/div[2]/div/div[2]/div[1]")
    private WebElementFacade lastName;

    @FindBy(xpath ="//*[@id=\"root\"]/div/div[2]/div[2]/div[2]/div/div[3]/div[1]")
    private WebElementFacade email;

    @FindBy(xpath ="//*[@id=\"root\"]/div/div[2]/div[2]/div[2]/div/div[4]/div[1]")
    private WebElementFacade mobile;

    @FindBy(xpath ="//*[@id=\"root\"]/div/div[2]/div[2]/div[2]/div/div[5]/div[1]")
    private WebElementFacade organizationId;







    public WebElementFacade geteditDetails_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return editDetails_btn;
    }
    public WebElementFacade getsearch_LEI() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return search_LEI;
    }
    public WebElementFacade getsearch_orgType() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return search_orgType;
    }
    public WebElementFacade getactive_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return  active_btn;
    }
    public WebElementFacade getroleMapping() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return  roleMapping;
    }
    public WebElementFacade getcancel_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return  cancel_btn;
    }
    public WebElementFacade getsubmit_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return  submit_btn;
    }
    public WebElementFacade getrolemappingDropbox() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return  rolemappingDropbox;
    }
    public WebElementFacade getFirstName() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return firstName;
    }
    public WebElementFacade getlastName() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return lastName;
    }
    public WebElementFacade getemail() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return email;
    }
    public WebElementFacade getmobile() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return mobile;
    }
    public WebElementFacade getorganizationId() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return organizationId;
    }




    public void roleMapping(){
        roleMapping.waitUntilClickable();
        roleMapping.type("Document initiator");
        //rolemappingDropbox.waitUntilClickable();
        rolemappingDropbox.sendKeys(Keys.ARROW_DOWN , Keys.RETURN);
        // rolemappingDropbox.click();
    }
    public void searchLEI() throws InterruptedException {

        search_LEI.typeAndEnter("jpmc");
    }
    public void searchOrgType() throws InterruptedException {

        search_orgType.type("PB");
    }
    public void clickCancel_btn(){
        cancel_btn.waitUntilClickable();
        cancel_btn.click();
        waitFor(3000);
    }

    public void clickSubmit_btn(){
        submit_btn.waitUntilClickable();
        submit_btn.click();
    }


    public void userInformation(){
        firstName.shouldContainOnlyText("First Name");
        lastName.shouldContainOnlyText("Last Name");
        email.shouldContainOnlyText("Email");
        mobile.shouldContainOnlyText("Mobile No.");
        organizationId.shouldContainOnlyText("Organisation Id");
        //equalsignorecase method implementation
    }
    public void listLEIEditScreen(){

    }
}
