package PageObjects.OrgManagement;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.util.List;

@Slf4j
@Data
public class OrgManagementPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    String predictiveSearchBarText="JPMORGAN CHASE & CO.";


    @FindBy(xpath="//div[@class='flex space-between flex-gap']//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;

    @FindBy(xpath="//div[normalize-space()='Organisations']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade organization_btn;

    @FindBy(xpath="//div[@class='title'][text()='Organisation onboarding']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade organization_text;


    @FindBy(xpath="//button[text()='Update']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade update_btn;

    @FindBy(xpath="//input[@placeholder='Search by LEI ID or organisation name']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade searchbar_listingPage;

    @FindBy(xpath ="//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[1]/div[2]/div[2]/table[1]/thead[1]/tr[1]/th['+i+']/div[1]")
    private WebElementFacade commonxpathTableheaders;

    @FindBy(xpath = "//th/div[text()='LEI ID']")
    private WebElementFacade LEIID_col;

    @FindBy(xpath = "//th/div[text()='Name of Organisations']")
    private WebElementFacade nameoforganization_col;

    @FindBy(xpath = "//th/div[text()='Address']")
    private WebElementFacade address_col;

    @FindBy(xpath = "//th/div[text()='Action']")
    private WebElementFacade action_col;

    @FindBy(xpath = "//tr[1]/td[1]")
    private WebElementFacade searchedLEIID;

    @FindBy(xpath = "//tr[1]/td[2]")
    private WebElementFacade searchednameofOrganization;

    @FindBy(xpath = "//div[text()='No Record Found']")
    private WebElementFacade norecordfound_txt;

    public void navigateToOrganizationScreen(){
        try {
            Assert.assertTrue(navigation_btn.isVisible());
            navigation_btn.waitUntilClickable();
            navigation_btn.click();
            organization_btn.waitUntilClickable();
            organization_btn.click();
        }catch (Exception e){
            log.error("Not able to navigate to Organization screen"+e);
            Assert.fail();
        }
    }

    public void typeInPredictiveSearchBar(List<String> lei){
        try {
            Assert.assertTrue(searchbar_listingPage.isVisible());
            searchbar_listingPage.typeAndEnter(lei.get(1));
            act.pause(Duration.ofSeconds(3)).build().perform();
        }catch (Exception e){
            log.error("Not able to interact with predictive search bar"+e);
            Assert.fail();
        }

    }
    public void checkPredictiveSearchBarVisible(){

        try {
            Assert.assertTrue(searchbar_listingPage.isVisible());
        }catch (AssertionError e){
            log.error("predictive search bar not visible");
        }
    }

    public void checkifonOrganizationscreen(){
        try {
            Assert.assertTrue(organization_text.isVisible());
            Assert.assertTrue(organization_text.getText().trim().equalsIgnoreCase("Organisation onboarding"));}
        catch (AssertionError e){
            log.error("Not able to reach organization screen");
        }
    }
    public void checkAllelementsonOrganizationscreen(){
        try {
            Assert.assertTrue(LEIID_col.isVisible());
            Assert.assertTrue(nameoforganization_col.isVisible());
            Assert.assertTrue(address_col.isVisible());
            Assert.assertTrue(action_col.isVisible());}
        catch (AssertionError e){
            log.error("Not all the columns are visible");
            Assert.fail();
        }
    }

    public void checkAllinformationregardinglei(){
        try {
            Assert.assertTrue(searchedLEIID.isVisible());
            Assert.assertTrue(searchednameofOrganization.isVisible());
        }catch (AssertionError e){
            Assert.assertTrue(norecordfound_txt.isVisible());
        }

    }
    public void checkUpdatebtn(){
        try {
            Assert.assertTrue(update_btn.isVisible());
        }catch (AssertionError e){
            log.error("Not able to interact with update button");
            Assert.fail();
        }

    }
    public void clickupdate_btn(){
        try {
            update_btn.waitUntilClickable();
            update_btn.click();
        }catch (Exception e){
            log.error("Not able to interact with update button"+e);
            Assert.fail();
        }
        }

}



