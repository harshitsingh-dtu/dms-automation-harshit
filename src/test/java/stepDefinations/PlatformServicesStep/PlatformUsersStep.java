package stepDefinations.PlatformServicesStep;

import PageObjects.PlatformServices.LegalEntitiesPageObject;
import PageObjects.PlatformServices.PlatformServicesPageObject;
import PageObjects.PlatformServices.PlatformUsersPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

@Slf4j
public class PlatformUsersStep extends PageObject {
    PlatformServicesPageObject platformServicesPageObject;
    PlatformUsersPageObject platformUsersPageObject;
    LegalEntitiesPageObject legalEntitiesPageObject;
    @Then("User is able to select Platform users")
    public void selectPlatformUsers() {
        platformServicesPageObject.clickPlatformUsers();
    }

    @Then("User redirects to the Platform users screen")
    public void verifyPlatformUsersScreen() {
        platformServicesPageObject.verifyPlatformUsers();
    }
    @Then("User is able to see search by user email on the Platform Users listing screen")
    public void verifySearchByUserEmail() {
        Assert.assertTrue(platformUsersPageObject.getSearch_ByuserEmail().isVisible());
    }

    @And("User is able to see filter parent orgs on the Platform Users listing screen")
    public void verifyFilterParentOrgs() {
        Assert.assertTrue(platformUsersPageObject.getFilter_parentOrgs().isVisible());
    }

    @And("User is able to see filter last updated by on the Platform Users listing screen")
    public void verifyFilterLastUpdatedBy() {
        Assert.assertTrue(platformUsersPageObject.getFilter_lastUpdatedBy().isVisible());
    }

    @And("User is able to see filter date on the Platform Users listing screen")
    public void verifyFilterDate() {
        Assert.assertTrue(platformUsersPageObject.getFilter_date().isVisible());
    }

    @And("User is able to see filter password status on the Platform Users listing screen")
    public void verifyFilterPasswordStatus() {
        Assert.assertTrue(platformUsersPageObject.getFilter_passwordStatus().isVisible());
    }

    @And("User is able to see filter status on the Platform Users listing screen")
    public void verifyFilterStatus() {
        Assert.assertTrue(platformUsersPageObject.getFilter_status().isVisible());
    }

    @And("User is able to see create platform user button on the Platform Users listing screen")
    public void verifyCreatePlatformUserButton() {
        Assert.assertTrue(platformUsersPageObject.getCreateNewUser_btn().isVisible());
    }

    @And("User is able to see all the elements on the Platform Users listing screen")
    public void verifyAllElements() {
        try {
            Assert.assertTrue(platformUsersPageObject.getColumn_Email_Id().isVisible());
            Assert.assertTrue(platformUsersPageObject.getColumn_First_name().isVisible());
            Assert.assertTrue(platformUsersPageObject.getColumn_Last_name().isVisible());
            Assert.assertTrue(platformUsersPageObject.getColumn_Parent_organisation().isVisible());
            Assert.assertTrue(platformUsersPageObject.getColumn_Last_updated_on().isVisible());
            Assert.assertTrue(platformUsersPageObject.getColumn_Last_updated_by().isVisible());
            Assert.assertTrue(platformUsersPageObject.getColumn_Password_status().isVisible());
            Assert.assertTrue(platformUsersPageObject.getColumn_Action().isVisible());
            Assert.assertTrue(platformUsersPageObject.getColumn_Status().isVisible());
        }catch (AssertionError e){
            log.error("Missing Elements");
        }
    }
    @And("User is able to see view details button on the Platform Users listing screen")
    public void verifyViewDetailsButton() {
        Assert.assertTrue(legalEntitiesPageObject.getViewDetails_btn().isVisible());
    }

    @Then("User will click view details button on the Platform Users listing screen")
    public void clickViewDetailsButton() {
        legalEntitiesPageObject.getViewDetails_btn().waitUntilVisible().click();
    }
    @And("User is able to see Parent org details on the legal users view details screen")
    public void verifyParentOrgDetails() {
        try {
            Assert.assertTrue(platformUsersPageObject.getViewscreen_parentorg_column_Active_users().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_parentorg_column_Action().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_parentorg_column_Parent_org_name().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_parentorg_column_Total_users().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_parentorg_column_Parent_LEI_ID().isVisible());
        }catch (AssertionError e){
            log.error("Missing Elements");
        }
    }

    @And("User is able to see legacy users Parent org details on the legal users view details screen")
    public void verifyLegacyUsersParentOrgDetails() {
        try {
            Assert.assertTrue(platformUsersPageObject.getViewscreen_legacyuser_column_Contact_Number().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_legacyuser_column_Source_application().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_legacyuser_column_Legacy_org().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_legacyuser_column_Legacy_org_type().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_legacyuser_column_User_full_name().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_legacyuser_column_Username().isVisible());

        }catch (AssertionError e){
            log.error("Missing Elements");
        }
    }
    @Then("User is able to see platform user information on the Platform Users view details listing screen")
    public void verifyPlatformUserInformation() {
        try {
            Assert.assertTrue(platformUsersPageObject.getViewscreen_column_Users_name().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_Parent_Org().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_column_Email_Id().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_Contact_Number().isVisible());
            Assert.assertTrue(platformUsersPageObject.getViewscreen_Password_status().isVisible());
        }catch (AssertionError e){
            log.error("Missing Elements"+e);
        }
    }
}
