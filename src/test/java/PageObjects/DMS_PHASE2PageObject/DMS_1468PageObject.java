package PageObjects.DMS_PHASE2PageObject;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import net.serenitybdd.screenplay.actions.Switch;
import net.thucydides.core.annotations.findby.By;
import org.junit.Assert;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

@Data
@Slf4j
public class DMS_1468PageObject extends PageObject {
    Random random=new Random();
    boolean skipFirst = true;
@FindBy(xpath = "//input[@placeholder='Select Doc Type']")
private WebElementFacade doctype_filter;
@FindBy(xpath = "//th[text()='Doc type']")
private WebElementFacade doctype_column;
@FindBy(xpath = "//div[@class='all-status']//button")
private WebElementFacade LEIOrgtypestatusmapping_list;
@FindBy(xpath = "//div[@role='presentation']//ul")
private WebElementFacade doctype_filter_list;
@FindBy(xpath = "//tr/td[3]")
private List<WebElementFacade> doctype_column_list;
@FindBy(xpath = "//button[@title='Clear']")
private WebElementFacade doctype_Filter_clear;
@FindBy(xpath = "//div[@class='info-head']")
private List<WebElementFacade> staticdata_heading_list;
@FindBy(xpath = "//div[@class='info-head']")
private List<WebElementFacade> staticdata_value_list;
@FindBy(xpath = "//tbody//tr//td[1]")
private List<WebElementFacade> LEIid_list_listingscreen;
@FindBy(xpath = "//input[@placeholder='Search by LEI id or organisation name']")
private WebElementFacade search_LEI;
@FindBy(xpath="//button[text()='Update']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
private WebElementFacade update_btn;
@FindBy(xpath = "//input[@placeholder='Search by LEIs id or name']")
private WebElementFacade search_LEI_onUpdatescreen;
@FindBy(xpath = "//tbody//td[1]")
private List <WebElementFacade> LEIid_list_onUpdatescreen;
@FindBy(xpath = "//table//thead//th[text()='Org type status']//following::th")
private List<WebElementFacade> Orgtype_status_list;
@FindBy(xpath = "//thead//th[1]//button[@value='Lite']")
private WebElementFacade FourWay_PB_Lite_button;
@FindBy(xpath = "//thead//th[1]//button[text()='Neutral']")
private WebElementFacade FourWay_PB_Neutral_button;
@FindBy(xpath = "//thead//th[1]//button[text()='Online']")
private WebElementFacade FourWay_PB_Online_button;
    @FindBy(xpath = "//thead//th[2]//button[@value='Lite']")
    private WebElementFacade FourWay_Client_Lite_button;
    @FindBy(xpath = "//thead//th[2]//button[text()='Neutral']")
    private WebElementFacade FourWay_Client_Neutral_button;
    @FindBy(xpath = "//thead//th[2]//button[text()='Online']")
    private WebElementFacade FourWay_Client_Online_button;
    @FindBy(xpath = "//thead//th[1]//button[@value='Lite']")
    private WebElementFacade DN_PB_Lite_button;
    @FindBy(xpath = "//thead//th[1]//button[text()='Neutral']")
    private WebElementFacade DN_PB_Neutral_button;
    @FindBy(xpath = "//thead//th[1]//button[text()='Online']")
    private WebElementFacade DN_PB_Online_button;
    @FindBy(xpath = "//thead//th[2]//button[@value='Lite']")
    private WebElementFacade DN_EB_Lite_button;
    @FindBy(xpath = "//thead//th[2]//button[text()='Neutral']")
    private WebElementFacade DN_EB_Neutral_button;
    @FindBy(xpath = "//thead//th[2]//button[text()='Online']")
    private WebElementFacade DN_EB_Online_button;
    @FindBy(xpath = "//thead//th[3]//button[@value='Lite']")
    private WebElementFacade DN_Client_Lite_button;
    @FindBy(xpath = "//thead//th[3]//button[text()='Neutral']")
    private WebElementFacade DN_Client_Neutral_button;
    @FindBy(xpath = "//thead//th[3]//button[text()='Online']")
    private WebElementFacade DN_Client_Online_button;
    @FindBy(xpath = "//button[text()='Submit']")
    private WebElementFacade submit_button_organisationUpdate;

  // Flag to skip the first item

    @FindBy(xpath = "//tbody//tr")
    private List<WebElementFacade> LEIid_list;
    @FindBy(xpath = "//tbody//tr[1]//td[4]")
    private WebElementFacade FourWay_PB;
    @FindBy(xpath = "//tbody//tr[1]//td[5]")
    private WebElementFacade FourWay_Client;
    @FindBy(xpath = "//tbody//tr[1]//td[4]")
    private WebElementFacade DN_PB;
    @FindBy(xpath = "//tbody//tr[1]//td[6]")
    private WebElementFacade DN_Client;
    @FindBy(xpath = "//tbody//tr[1]//td[5]")
    private WebElementFacade DN_EB;
    @FindBy(xpath = "//tbody//tr[1]//td[2]")
    private WebElementFacade LEI_name;
    @FindBy(xpath = "//div[@class='status-container']")
    private WebElementFacade side_window;
    @FindBy(xpath = "//div[@role='dialog']//button[text()='Yes']")
    private WebElementFacade confirmation_yes_btn;
    @FindBy(xpath = "//div[@role='dialog']//button[text()='No']")
    private WebElementFacade confirmation_no_btn;

    @FindBy(xpath = "//div[text()=\"Are you sure you want to proceed?\"]")
    private WebElementFacade sureelement;
    @FindBy(xpath = "//div[contains(text(),'Are you sure you want to proc')]")
    private WebElementFacade popupelement;
    @FindBy(xpath = "//div[text()=\"Status Updated successfully\"]")
    private WebElementFacade successmessage;

    @FindBy(xpath = "//div[@class='status-container']//thead//th[1]//button[@value='Lite']")
    private WebElementFacade side_window_PB_Lite_button;
    @FindBy(xpath = "//div[@class='status-container']//thead//th[1]//button[text()='Neutral']")
    private WebElementFacade side_window_PB_Neutral_button;
    @FindBy(xpath = "//div[@class='status-container']//thead//th[1]//button[text()='Online']")
    private WebElementFacade side_window_PB_Online_button;
    @FindBy(xpath = "//div[@class='status-container']//thead//th[2]//button[@value='Lite']")
    private WebElementFacade side_window_EB_Lite_button;
    @FindBy(xpath = "//div[@class='status-container']//thead//th[2]//button[text()='Neutral']")
    private WebElementFacade side_window_EB_Neutral_button;
    @FindBy(xpath = "//div[@class='status-container']//thead//th[2]//button[text()='Online']")
    private WebElementFacade side_window_EB_Online_button;
    @FindBy(xpath = "//div[@class='status-container']//thead//th[3]//button[@value='Lite']")
    private WebElementFacade side_window_Client_Lite_button;
    @FindBy(xpath = "//div[@class='status-container']//thead//th[3]//button[text()='Neutral']")
    private WebElementFacade side_window_Client_Neutral_button;
    @FindBy(xpath = "//div[@class='status-container']//thead//th[3]//button[text()='Online']")
    private WebElementFacade side_window_Client_Online_button;


     // Flag to skip the first item
    public void check_status_present(List<String> list){
    try {
        boolean skipFirst = true;
        for(String item: list){
            if (skipFirst) {
                skipFirst = false;  // Unset the flag after skipping the first item
                continue;           // Continue to the next iteration
            }
            find(LEIOrgtypestatusmapping_list+"[text()='"+item+"']").isVisible();

        }
    }catch (Exception e){
        log.error("Can't get the LEI Org type status mapping list"+e);
        Assert.fail();
    }
}
public void check_doctype_filter_list(List<String> list){
        String fiter_list=doctype_filter_list.getText();
    boolean skipFirst = true;
    for(String item: list){
            if (skipFirst) {
                skipFirst = false;  // Unset the flag after skipping the first item
                continue;           // Continue to the next iteration
            }
            if (fiter_list.contains(item)) {
                continue;
            }
            else {
                log.error("Doc types do not match");
                Assert.fail();
            }

        }
}
public void select_doc_type_and_checkresult_inLEImappingtable(List<String> list){
    boolean skipFirst = true;
    for(String item: list){
        if (skipFirst) {
            skipFirst = false;  // Unset the flag after skipping the first item
            continue;           // Continue to the next iteration
        }
        doctype_filter.clear();
        withAction().moveToElement(doctype_filter).click().sendKeys(item).pause(Duration.ofSeconds(3)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).pause(Duration.ofSeconds(3)).build().perform();
        for (int i=0;i<=doctype_column_list.size()-1;i++){
            if (!doctype_column_list.get(i).getText().equalsIgnoreCase(item)){
                Assert.fail();
            }
        }

    }
}
public void select_doctype_and_checkresult_indoctype_filter(List<String> list){
    boolean skipFirst = true;
    try {
            for(String item: list) {
                if (skipFirst) {
                    skipFirst = false;  // Unset the flag after skipping the first item
                    continue;           // Continue to the next iteration
                }
                doctype_filter.clear();
                doctype_filter.typeAndEnter(item);
                withAction().pause(Duration.ofSeconds(5)).build().perform();
        }
    }
        catch (Exception e){
            log.error("Doc types not found"+e);
            Assert.fail();
        }
}

public void verify_static_information(){
        try {
    List<String> headings= new ArrayList<>();
    List<String> values= new ArrayList<>();
    doctype_filter.waitUntilVisible();
    for (int item=1;item<=staticdata_heading_list.size()-1;item++){
            headings.add(staticdata_heading_list.get(item).getText());
            values.add(staticdata_value_list.get(item).getText());
            if (item==staticdata_heading_list.size()){
                withAction().moveToElement(doctype_filter).click().sendKeys(Keys.ARROW_DOWN,Keys.ARROW_DOWN,Keys.RETURN).pause(Duration.ofSeconds(3)).build().perform();
                for (int check=1;check<=staticdata_heading_list.size();check++){
                    Assert.assertTrue(headings.contains(staticdata_heading_list.get(check).getText()));
                    Assert.assertTrue(values.contains(staticdata_value_list.get(check).getText()));
                }
            }
        }
}catch (Exception e){
        log.error("Static information does not match after change in filter"+e);
        Assert.fail();}
}
public void click_on_random_Organisation_Update_button(){
        try {
            int list_item=random.nextInt(LEIid_list_listingscreen.size());
            withAction().moveToElement(search_LEI).click().sendKeys(LEIid_list_listingscreen.get(list_item).getText()).moveToElement(update_btn).click().build().perform();
        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }

}
  public void   search_for_lei_id_or_name_that_belongs_to_doc_type_searched(){
        try {
            int list_item=random.nextInt(LEIid_list_onUpdatescreen.size());
            withAction().moveToElement(search_LEI_onUpdatescreen).click().sendKeys(LEIid_list_onUpdatescreen.get(list_item).getText()).build().perform();
            if (LEIid_list_onUpdatescreen.isEmpty()){
                Assert.fail();
            }
        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }
  }
    public void search_for_lei_id_or_name_that_does_not_belong_to_doc_type_searched(List<String>list){
        try {
            search_LEI_onUpdatescreen.clear();
            withAction().moveToElement(search_LEI_onUpdatescreen).click().sendKeys(list.get(1)).build().perform();
            if (LEIid_list_onUpdatescreen.isEmpty()){
                Assert.fail();
            }
            else if (find(By.xpath("//tbody//tr[1]")).getText().equalsIgnoreCase("No Record Found")){
                Assert.fail();
            }
        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }
    }
    public void check_orgtype_onOrganisationUpdatescreen(List<String>list){
        try {
            for (String item:list){
                for (int index=1;index<=Orgtype_status_list.size()-1;){
                    if (!Orgtype_status_list.get(index).getText().equalsIgnoreCase(item)){
                        if (index<Orgtype_status_list.size()){
                            index++;
                        } else if (index== Orgtype_status_list.size()) {
                            Assert.fail();
                        }
                    }
                }
            }
        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }
    }
    public void Bulk_update_for_PB_toOnline(){
       try {
           if (doctype_filter.getText().equalsIgnoreCase("DN")){
               withAction().moveToElement(DN_PB_Online_button).click().build().perform();
           }
           else {
               withAction().moveToElement(FourWay_PB_Online_button).click().build().perform();
           }

       }catch (Exception e){
           log.error(""+e);
           Assert.fail();
       }
    }
    public void Bulk_update_for_PB_toLite(){
        try {
            if (doctype_filter.getText().equalsIgnoreCase("DN")){
                withAction().moveToElement(DN_PB_Lite_button).click().build().perform();
            }
            else {
                withAction().moveToElement(FourWay_PB_Lite_button).click().build().perform();
            }
            confirmation_yes_btn.waitUntilClickable();
            withAction().moveToElement(confirmation_yes_btn).click().build().perform();

        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }
    }
    public void Bulk_update_for_Client_toOnline(){
        try {
            if (doctype_filter.getText().equalsIgnoreCase("DN")){
                withAction().moveToElement(DN_Client_Online_button).click().build().perform();
            }
            else {
                withAction().moveToElement(FourWay_Client_Online_button).click().build().perform();
            }

        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }
    }
    public void Bulk_update_for_Client_toLite(){
        try {
            if (doctype_filter.getText().equalsIgnoreCase("DN")){
                withAction().moveToElement(DN_Client_Lite_button).click().build().perform();
            }
            else {
                withAction().moveToElement(FourWay_Client_Lite_button).click().build().perform();
            }
            confirmation_yes_btn.waitUntilClickable();
            withAction().moveToElement(confirmation_yes_btn).click().build().perform();

        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }
    }
    public void Bulk_update_for_EB_toOnline(){
        try {
                withAction().moveToElement(DN_EB_Online_button).click().build().perform();
        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }
    }
    public void Bulk_update_for_EB_toLite(){
        try {
            withAction().moveToElement(DN_EB_Lite_button).click().build().perform();
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            confirmation_yes_btn.waitUntilClickable();
            withAction().moveToElement(confirmation_yes_btn).click().build().perform();
        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }
    }
    public void search_random_LEIid(){
        int list_item=random.nextInt(LEIid_list_onUpdatescreen.size());
        withAction().moveToElement(search_LEI_onUpdatescreen).click().sendKeys(LEIid_list_onUpdatescreen.get(list_item).getText()).pause(Duration.ofSeconds(4)).build().perform();
    }
public void LEI_changeStatusTo_Online(List<String> list){
        try {
            if (doctype_filter.getText().equalsIgnoreCase("DN")){
                if (list.get(1).trim().equalsIgnoreCase("PB") && DN_PB.getText().equalsIgnoreCase("Lite")){
                    withAction().moveToElement(DN_PB).click().build().perform();
                } else if (list.get(1).trim().equalsIgnoreCase("EB") && DN_EB.getText().equalsIgnoreCase("Lite")) {
                    withAction().moveToElement(DN_EB).click().build().perform();

                } else if (list.get(1).trim().equalsIgnoreCase("Client") && DN_Client.getText().equalsIgnoreCase("Lite")) {
                    withAction().moveToElement(DN_Client).click().build().perform();

                }
            }else {
                if (list.get(1).trim().equalsIgnoreCase("PB") && FourWay_PB.getText().equalsIgnoreCase("Lite")){
                    withAction().moveToElement(FourWay_PB).click().build().perform();
                }  else if (list.get(1).trim().equalsIgnoreCase("Client") && FourWay_Client.getText().equalsIgnoreCase("Lite")) {
                    withAction().moveToElement(FourWay_Client).click().build().perform();

                }
            }
        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }
}
    public void LEI_changeStatusTo_Lite(List<String> list){
        try {
            if (doctype_filter.getText().equalsIgnoreCase("DN")){
                if (list.get(1).trim().equalsIgnoreCase("PB") && DN_PB.getText().equalsIgnoreCase("Online")){
                    withAction().moveToElement(DN_PB).click().build().perform();
                    confirmation_yes_btn.waitUntilClickable();
                    withAction().moveToElement(confirmation_yes_btn).click().build().perform();
                } else if (list.get(1).trim().equalsIgnoreCase("EB") && DN_EB.getText().equalsIgnoreCase("Online")) {
                    withAction().moveToElement(DN_EB).click().build().perform();

                    confirmation_yes_btn.waitUntilVisible();
                    withAction().moveToElement(confirmation_yes_btn).click().build().perform();

                } else if (list.get(1).trim().equalsIgnoreCase("Client") && DN_Client.getText().equalsIgnoreCase("Online")) {
                    withAction().moveToElement(DN_Client).click().build().perform();

                    confirmation_yes_btn.waitUntilVisible();
                    withAction().moveToElement(confirmation_yes_btn).click().build().perform();

                }
            }else {
                if (list.get(1).trim().equalsIgnoreCase("PB") && FourWay_PB.getText().equalsIgnoreCase("Online")){
                    withAction().moveToElement(FourWay_PB).click().build().perform();

                    confirmation_yes_btn.waitUntilVisible();
                    withAction().moveToElement(confirmation_yes_btn).click().build().perform();
                }  else if (list.get(1).trim().equalsIgnoreCase("Client") && FourWay_Client.getText().equalsIgnoreCase("Online")) {
                    withAction().moveToElement(FourWay_Client).click().build().perform();

                    confirmation_yes_btn.waitUntilVisible();
                    withAction().moveToElement(confirmation_yes_btn).click().build().perform();

                }
            }
        }catch (Exception e){
            log.error(""+e);
            Assert.fail();
        }
    }
public void bulk_update_sidewindow_toOnline(List<String> list){
        if (list.get(1).trim().equalsIgnoreCase("PB")){
            withAction().moveToElement(side_window_PB_Online_button).click().build().perform();
        } else if (list.get(1).trim().equalsIgnoreCase("Client")) {
            withAction().moveToElement(side_window_Client_Online_button).click().build().perform();
        }
        else {
            withAction().moveToElement(side_window_EB_Online_button).click().build().perform();
        }
}
    public void bulk_update_sidewindow_toLite(List<String> list){
        if (list.get(1).trim().equalsIgnoreCase("PB")){
            withAction().moveToElement(side_window_PB_Lite_button).click().build().perform();
        } else if (list.get(1).trim().equalsIgnoreCase("Client")) {
            withAction().moveToElement(side_window_Client_Lite_button).click().build().perform();
        }
        else {
            withAction().moveToElement(side_window_EB_Lite_button).click().build().perform();
        }
    }


}
