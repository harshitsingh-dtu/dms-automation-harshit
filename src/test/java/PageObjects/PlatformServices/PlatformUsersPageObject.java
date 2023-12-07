package PageObjects.PlatformServices;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;

@Slf4j
@Data
public class PlatformUsersPageObject extends PageObject {
    @FindBy(xpath = "//input[@placeholder='Search by user email']")
    private WebElementFacade search_ByuserEmail;
    @FindBy(xpath = "//label[text()='All parent orgs']")
    private WebElementFacade filter_parentOrgs;
    @FindBy(xpath = "//label[text()='Last updated by']")
    private WebElementFacade filter_lastUpdatedBy;
    @FindBy(xpath = "//div[@class='datetimerange']")
    private WebElementFacade filter_date;
    @FindBy(xpath = "")
    private WebElementFacade filter_startDate;
    @FindBy(xpath = "//label[text()='All password status']")
    private WebElementFacade filter_passwordStatus;
    @FindBy(xpath = "//label[text()='All status']")
    private WebElementFacade filter_status;
    @FindBy(xpath = "//button[text()='+ Create Platform User']")
    private WebElementFacade createNewUser_btn;
//    listing screen column elements
    @FindBy(xpath = "//div[text()='Email Id']")
    private WebElementFacade column_Email_Id;
    @FindBy(xpath = "//div[text()='First name']")
    private WebElementFacade column_First_name;
    @FindBy(xpath = "//div[text()='Last name']")
    private WebElementFacade column_Last_name;
    @FindBy(xpath = "//div[text()='Parent organisation']")
    private WebElementFacade column_Parent_organisation;
    @FindBy(xpath = "//div[text()='Last updated by']")
    private WebElementFacade column_Last_updated_by;
    @FindBy(xpath = "//div[text()='Last updated on (UTC)']")
    private WebElementFacade column_Last_updated_on;
    @FindBy(xpath = "//div[text()='Password status']")
    private WebElementFacade column_Password_status;
    @FindBy(xpath = "//div[text()='Status']")
    private WebElementFacade column_Status;
    @FindBy(xpath = "//div[text()='Action']")
    private WebElementFacade column_Action;
//    view screen elements
@FindBy(xpath = "//div[text()=\"User's name\"]")
private WebElementFacade viewscreen_column_Users_name;
@FindBy(xpath = "//div[text()=\"Email ID\"]")
private WebElementFacade viewscreen_column_Email_Id;
    @FindBy(xpath = "//div[text()=\"Parent Org\"]")
    private WebElementFacade viewscreen_Parent_Org;
    @FindBy(xpath = "//div[text()=\"Contact number\"]")
    private WebElementFacade viewscreen_Contact_Number;
    @FindBy(xpath = "//div[text()=\"Password status\"]")
    private WebElementFacade viewscreen_Password_status;

    @FindBy(xpath = "//div[@class=\"custom_accordion parent-org-details\"]//div[text()=\"Parent LEI ID\"]")
    private WebElementFacade viewscreen_parentorg_column_Parent_LEI_ID;
    @FindBy(xpath = "//div[@class=\"custom_accordion parent-org-details\"]//div[text()=\"Parent org name\"]")
    private WebElementFacade viewscreen_parentorg_column_Parent_org_name;
    @FindBy(xpath = "//div[@class=\"custom_accordion parent-org-details\"]//div[text()=\"Active users\"]")
    private WebElementFacade viewscreen_parentorg_column_Active_users;
    @FindBy(xpath = "//div[@class=\"custom_accordion parent-org-details\"]//div[text()=\"Total users\"]")
    private WebElementFacade viewscreen_parentorg_column_Total_users;
    @FindBy(xpath = "//div[@class=\"custom_accordion parent-org-details\"]//div[text()=\"Action\"]")
    private WebElementFacade viewscreen_parentorg_column_Action;

    @FindBy(xpath = "//div[@class=\"custom_accordion legacy-user-details\"]//div[text()=\"User's full name\"]")
    private WebElementFacade viewscreen_legacyuser_column_User_full_name;
    @FindBy(xpath = "//div[@class=\"custom_accordion legacy-user-details\"]//div[text()=\"Username\"]")
    private WebElementFacade viewscreen_legacyuser_column_Username;
    @FindBy(xpath = "//div[@class=\"custom_accordion legacy-user-details\"]//div[text()=\"Contact Number\"]")
    private WebElementFacade viewscreen_legacyuser_column_Contact_Number;
    @FindBy(xpath = "//div[@class=\"custom_accordion legacy-user-details\"]//div[text()=\"Legacy org\"]")
    private WebElementFacade viewscreen_legacyuser_column_Legacy_org;
    @FindBy(xpath = "//div[@class=\"custom_accordion legacy-user-details\"]//div[text()=\"Legacy org type\"]")
    private WebElementFacade viewscreen_legacyuser_column_Legacy_org_type;
    @FindBy(xpath = "//div[@class=\"custom_accordion legacy-user-details\"]//div[text()=\"Source application\"]")
    private WebElementFacade viewscreen_legacyuser_column_Source_application;
}
