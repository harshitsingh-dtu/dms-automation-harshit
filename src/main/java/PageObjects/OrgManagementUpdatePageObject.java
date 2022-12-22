package PageObjects;

import base.BasePage;
import dev.failsafe.internal.util.Assert;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;

public class OrgManagementUpdatePageObject extends PageObject {
    BasePage basePage;
    String[] organizationinfo = {"Organisation id", "Organisation name", "Active users","Total users","Address"};

    @FindBy(xpath="//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[1]/div[2]/div[2]/table[1]/tbody[1]/tr[1]/td[4]/button[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade update_btn;

    @FindBy(xpath="//div[@class='content-label']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade organizationinformation_txt;

    @FindBy(xpath="//div[@class='lei-label']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade leiorgtypestatus_txt;

    @FindBy(xpath="//input[@placeholder='Search by LEIs ID or name']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade searchbar;

    @FindBy(xpath="//body/div/div/div/div/div/div/div[2]/div[1]/div[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade orgnaizationid_col;

    @FindBy(xpath = "//*[@id=\"root\"]/div/div[2]/div/div[2]/div[2]/div[2]/div[1]/div[2]")
    private WebElementFacade organizationid;


    @FindBy(xpath="//body/div/div/div/div/div/div/div[2]/div[2]/div[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade organizationname_col;

    @FindBy(xpath="//*[@id=\"root\"]/div/div[2]/div/div[2]/div[2]/div[2]/div[2]/div[2]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade organizationname;

    @FindBy(xpath="//body/div/div/div/div/div/div/div[2]/div[3]/div[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade activeusers_col;

    @FindBy(xpath="//*[@id=\"root\"]/div/div[2]/div/div[2]/div[2]/div[2]/div[3]/div[2]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade activeusers;

    @FindBy(xpath="//body/div/div/div/div/div/div/div[2]/div[4]/div[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade totalusers_col;

    @FindBy(xpath="//*[@id=\"root\"]/div/div[2]/div/div[2]/div[2]/div[2]/div[4]/div[2]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade totalusers;

    @FindBy(xpath="//body/div/div/div/div/div/div/div[2]/div[5]/div[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade address_col;

    @FindBy(xpath="//*[@id=\"root\"]/div/div[2]/div/div[2]/div[2]/div[2]/div[5]/div[2]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade address;

    @FindBy(xpath="//button[normalize-space()='Cancel']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade cancelbtn;

    @FindBy(xpath="//button[normalize-space()='Submit']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade submitbtn;

    @FindBy(xpath="//button[normalize-space()='Submit']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade togglebtn;

    @FindBy(xpath = "//tr[1]//th[1]")
    private WebElementFacade leiid_col;

    @FindBy(xpath = "//*[@id=\"root\"]/div/div[2]/div/div[2]/div[3]/div/div[2]/div/div/table/thead/tr[1]/th[2]")
    private WebElementFacade name_col;

    @FindBy(xpath = "//*[@id=\"root\"]/div/div[2]/div/div[2]/div[3]/div/div[2]/div/div/table/thead/tr[1]/th[3]")
    private WebElementFacade orgtypestatus_col;

    @FindBy(xpath = "//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[3]/div[1]/div[2]/div[1]/div[1]/table[1]/tbody[1]/tr[1]/td[3]/div[1]/div[1]/label[1]/span[2]")
    private WebElementFacade PBtoggle_btn;

    @FindBy(xpath = "/html[1]/body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[3]/div[1]/div[2]/div[1]/div[1]/table[1]/tbody[1]/tr[1]/td[4]/div[1]/div[1]/label[1]/span[2]")
    private WebElementFacade EBtoggle_btn;

    @FindBy(xpath = "//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[3]/div[1]/div[2]/div[1]/div[1]/table[1]/tbody[1]/tr[1]/td[5]/div[1]/div[1]/label[1]")
    private WebElementFacade Clienttoggle_btn;

    public WebElementFacade getOrgtypestatus_col(){return orgtypestatus_col;}
    public WebElementFacade getName_col(){return name_col;}
    public WebElementFacade getLeiid_col(){return leiid_col;}
    public WebElementFacade getupdate_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return update_btn;
    }
    public WebElementFacade getorganizationinformation_txt() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return organizationinformation_txt;
    }
    public WebElementFacade getleiorgtypestatus_txt() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return leiorgtypestatus_txt;
    }
    public WebElementFacade getsearchbar() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return searchbar;
    }
    public WebElementFacade getOrgnaizationid_col() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return orgnaizationid_col;
    }
    public WebElementFacade getOrgnaizationid() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return organizationid;
    }
    public WebElementFacade getOrganizationname_col() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return organizationname_col;
    }
    public WebElementFacade getOrganizationname() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return organizationname;
    }
    public WebElementFacade getActiveusers_col() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return activeusers_col;
    }
    public WebElementFacade getActiveusers() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return activeusers;
    }
    public WebElementFacade getTotalusers() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return totalusers;
    }
    public WebElementFacade getTotalusers_col() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return totalusers_col;
    }
    public WebElementFacade getAddress_col() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return address_col;
    }
    public WebElementFacade getAddress() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return address;
    }
    public WebElementFacade getcancelbtn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return cancelbtn;
    }
    public WebElementFacade getsubmitbtn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return submitbtn;
    }
    public WebElementFacade gettogglebtn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return togglebtn;
    }
    public WebElementFacade getPBtoggle_btn(){return PBtoggle_btn;}

    public void checkifonupdatescreen(){
        organizationinformation_txt.shouldBePresent();
    }
    public void checkifuserinfocol(){
        organizationname_col.shouldBePresent();
        organizationid.shouldBePresent();
        orgnaizationid_col.shouldBePresent();
        organizationname.shouldBePresent();
        activeusers_col.shouldBePresent();
        activeusers.shouldBePresent();
        totalusers_col.shouldBePresent();
        totalusers.shouldBePresent();
        address_col.shouldBePresent();
        address.shouldBePresent();
    }

    public void checkifsearchbar(){
        searchbar.shouldBePresent();
    }
    public void checkifLEIorgtypestatustable(){
        leiid_col.shouldBePresent();
        name_col.shouldBePresent();
        orgtypestatus_col.shouldBePresent();
    }
    public void checkifcancelbtn(){
        cancelbtn.shouldBePresent();
    }
    public void checkifsubmitbtn(){
        submitbtn.shouldBePresent();
    }
    public void searchleiOnUpdatescreen(){
        searchbar.waitUntilClickable();
        searchbar.click();
        searchbar.type("jpmc");
    }
    public void changePBtoggle(){
        PBtoggle_btn.click();
    }
    public void changeEBtoggle(){
        EBtoggle_btn.click();
    }
    public void changeClienttoggle(){
        Clienttoggle_btn.click();
    }

}
