package PageObjects;

import base.BasePage;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.fluentlenium.core.wait.FluentWait;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

public class OrgManagementPageObject extends PageObject {
    BasePage basePage;
    String predictiveSearchBarText="JPMC";
    int i;

    @FindBy(xpath="//body//div//div//div//div//div//div//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;

    @FindBy(xpath="//div[normalize-space()='Organisations']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade organization_btn;

    @FindBy(xpath="//body/div/div/div/div/div[2]/div[1]/div[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade organization_text;


    @FindBy(xpath="/html[1]/body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[1]/div[2]/div[2]/table[1]/tbody[1]/tr[1]/td[4]/button[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade update_btn;

    @FindBy(xpath="//input[@placeholder='Search by LEI ID or organisation name']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade searchbar_listingPage;

    @FindBy(xpath ="//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[1]/div[2]/div[2]/table[1]/thead[1]/tr[1]/th['+i+']/div[1]")
    private WebElementFacade commonxpathTableheaders;




    public WebElementFacade getnavigation_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return navigation_btn;
    }
    public WebElementFacade getorganization_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return organization_btn;
    }
    public WebElementFacade getorganization_text() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return organization_text;
    }
    public WebElementFacade getupdate_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return update_btn;
    }
    public WebElementFacade getsearchbar_listingPage() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return searchbar_listingPage;
    }
    public WebElementFacade getCommonxpathTableheaders(){
        return commonxpathTableheaders;
    }


    public void navigateToOrganizationScreen(){
        navigation_btn.isVisible();
        navigation_btn.waitUntilClickable();
        navigation_btn.click();
        organization_btn.waitUntilClickable();
        organization_btn.click();

    }

    public void typeInPredictiveSearchBar(){
        //searchbar_listingPage.waitUntilVisible();
        searchbar_listingPage.isVisible();
        searchbar_listingPage.typeAndEnter(predictiveSearchBarText);
    }
    public void checkPredictiveSearchBarVisible(){
        searchbar_listingPage.isVisible();
    }

    public void checkifonOrganizationscreen(){
        organization_text.shouldContainText("Organisation onboarding");
    }
    public void checkAllelementsonOrganizationscreen(){
        for (int i=1;i<=4;i++){
            commonxpathTableheaders.shouldBeVisible();
//            if (i==1){
//                commonxpathTableheaders.shouldContainText("LEI ID");
//            }
//            else if (i==2){
//                commonxpathTableheaders.shouldContainText("Name of Organisations");
//            }
//            else if (i==3){
//                commonxpathTableheaders.shouldContainText("Address");
//            }
//            else if (i==4){
//                commonxpathTableheaders.shouldContainText("Action");
//            }
        }
    }

    public void checkAllinformationregardinglei(){

    }
    public void checkUpdatebtn(){
        update_btn.shouldBePresent();
    }
    public void clickupdate_btn(){
        update_btn.waitUntilClickable();
        update_btn.click();}

}



