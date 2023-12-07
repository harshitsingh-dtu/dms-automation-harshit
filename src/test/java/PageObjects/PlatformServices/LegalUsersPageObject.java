package PageObjects.PlatformServices;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;

@Slf4j
@Data
public class LegalUsersPageObject extends PageObject {
    @FindBy(xpath = "//input[@placeholder='Search by user name & email']")
    private WebElementFacade search_ByEmailid;
    @FindBy(xpath = "//label[text()='Select legacy orgs']")
    private WebElementFacade filter_legacyorgs;
    @FindBy(xpath = "//label[text()='All legacy org types']")
    private WebElementFacade filter_legacyorgstype;
    @FindBy(xpath = "//label[text()='All applications']")
    private WebElementFacade filter_applications;
    @FindBy(xpath = "//label[text()='Status']")
    private WebElementFacade filter_status;
//    listing screen elements

    @FindBy(xpath = "//tr//th//div[text()='Legacy user’s name']")
    private WebElementFacade column_LegacyUsername;
    @FindBy(xpath = "//tr//th//div[text()='Username']")
    private WebElementFacade column_Username;
    @FindBy(xpath = "//tr//th//div[text()='Email Id']")
    private WebElementFacade column_Email_Id;
    @FindBy(xpath = "//tr//th//div[text()='Contact Number']")
    private WebElementFacade column_Contact_Number;
    @FindBy(xpath = "//tr//th//div[text()='Legacy org']")
    private WebElementFacade column_Legacy_org;
    @FindBy(xpath = "//tr//th//div[text()='Legacy org type']")
    private WebElementFacade column_Legacy_org_type;
    @FindBy(xpath = "//tr//th//div[text()='Source Application']")
    private WebElementFacade column_Source_Application;
    @FindBy(xpath = "//tr//th//div[text()='Platform user']")
    private WebElementFacade column_Platform_user;
    @FindBy(xpath = "//tr//th//div[text()='Action']")
    private WebElementFacade column_Action;
//    view screen elements
@FindBy(xpath = "//div[text()=\"Legacy User's name\"]")
private WebElementFacade viewScreen_column_LegacyUsername;
@FindBy(xpath = "//div[text()=\"Username\"]")
private WebElementFacade viewScreen_column_Username;
    @FindBy(xpath = "//div[@class=\"details-card \"]//div[text()=\"Email ID\"]")
    private WebElementFacade viewScreen_column_Email_ID;
    @FindBy(xpath = "//div[@class=\"details-card \"]//div[text()=\"Contact number\"]")
    private WebElementFacade viewScreen_column_Contact_number;
    @FindBy(xpath = "//div[@class=\"details-card \"]//div[text()=\"Legacy Org\"]")
    private WebElementFacade viewScreen_column_Legacy_Org;
    @FindBy(xpath = "//div[@class=\"details-card \"]//div[text()=\"Legacy Org type\"]")
    private WebElementFacade viewScreen_column_Legacy_Org_type;
    @FindBy(xpath = "//div[@class=\"details-card \"]//div[text()=\"Source Application\"]")
    private WebElementFacade viewScreen_column_Source_Application;
    @FindBy(xpath = "//div[@class=\"details-card \"]//div[text()=\"Platform status\"]")
    private WebElementFacade viewScreen_column_Platform_status;


    @FindBy(xpath = "//div[@class=\"custom_accordion platform-user-acc\"]//div[text()=\"User’s name\"]")
    private WebElementFacade viewScreen_platformcolumn_username;
    @FindBy(xpath = "//div[@class=\"custom_accordion platform-user-acc\"]//div[text()=\"Email ID\"]")
    private WebElementFacade viewScreen_platformcolumn_Email_ID;
    @FindBy(xpath = "//div[@class=\"custom_accordion platform-user-acc\"]//div[text()=\"Parent LEI ID\"]")
    private WebElementFacade viewScreen_platformcolumn_Parent_LEI_ID;
    @FindBy(xpath = "//div[@class=\"custom_accordion platform-user-acc\"]//div[text()=\"Parent Org name\"]")
    private WebElementFacade viewScreen_platformcolumn_Parent_Org_name;
    @FindBy(xpath = "//div[@class=\"custom_accordion platform-user-acc\"]//div[text()=\"Contact number\"]")
    private WebElementFacade viewScreen_platformcolumn_Contact_number;
    @FindBy(xpath = "//div[@class=\"custom_accordion platform-user-acc\"]//div[text()=\"Status\"]")
    private WebElementFacade viewScreen_platformcolumn_Status;
    @FindBy(xpath = "//div[@class=\"custom_accordion platform-user-acc\"]//div[text()=\"Password status\"]")
    private WebElementFacade viewScreen_platformcolumn_Password_status;
    @FindBy(xpath = "//div[@class=\"custom_accordion platform-user-acc\"]//div[text()=\"Action\"]")
    private WebElementFacade viewScreen_platformcolumn_Action;

    @FindBy(xpath = "///div[@class=\"custom_accordion legacy-org-acc\"]//div[text()=\"Name of legacy Org\"]")
    private WebElementFacade viewScreen_legacycolumn_Name_of_legacy_Org;
    @FindBy(xpath = "///div[@class=\"custom_accordion legacy-org-acc\"]//div[text()=\"Legacy Org type\"]")
    private WebElementFacade viewScreen_legacycolumn_Legacy_Org_type;
    @FindBy(xpath = "///div[@class=\"custom_accordion legacy-org-acc\"]//div[text()=\"Source Application\"]")
    private WebElementFacade viewScreen_legacycolumn_Source_Application;
    @FindBy(xpath = "///div[@class=\"custom_accordion legacy-org-acc\"]//div[text()=\"Parent LEI ID\"]")
    private WebElementFacade viewScreen_legacycolumn_Parent_LEI_ID;
    @FindBy(xpath = "///div[@class=\"custom_accordion legacy-org-acc\"]//div[text()=\"Parent Org name\"]")
    private WebElementFacade viewScreen_legacycolumn_Parent_Org_name;
    @FindBy(xpath = "///div[@class=\"custom_accordion legacy-org-acc\"]//div[text()=\"Action\"]")
    private WebElementFacade viewScreen_legacycolumn_Action;

}
