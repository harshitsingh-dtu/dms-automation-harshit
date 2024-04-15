package stepDefinations.ApprovalMatrix;

import PageObjects.Approval.ApprovalMatrixPageObject;
import PageObjects.Approval.ApprovalMatrixCreatePageObject;
import PageObjects.Approval.ApprovalMatrixPageObject;
import PageObjects.Approval.ApprovalMatrixUpdatePageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.util.List;

public class ApprovalMatrixStep extends PageObject {
    ApprovalMatrixPageObject approvalMatrixPageObject;
    ApprovalMatrixCreatePageObject approvalMatrixCreatePageObject;
    ApprovalMatrixUpdatePageObject approvalMatrixUpdatePageObject;

    @Given("user is on approval matrix listing screen")
    public void user_is_on_approval_matrix_listing_screen(){
        approvalMatrixPageObject.navigateToApprovalMatrixListingScreen();
        Assert.assertTrue(approvalMatrixPageObject.getApprovalMatrix_txt().isVisible());
    }

    @Given("user opens approval matrix screen")
    public void user_opens_approval_matrix_screen(){
        approvalMatrixPageObject.OpenApprovalMatrixScreen();
        Assert.assertTrue(approvalMatrixPageObject.getApprovalMatrix_txt().isVisible());
    }
    @Then("user will be able to see create approval matrix button")
    public void user_will_be_able_to_see_create_approval_matrix_button(){
        Assert.assertTrue( approvalMatrixPageObject.getCreate_btn().isVisible());
    }
    @And("user will be able to see search bar")
    public void user_will_be_able_to_see_search_bar(){
        Assert.assertTrue(approvalMatrixPageObject.getSearchBar().isVisible());
    }

    @And("user will be able to see organization name, LEIs name, org type, doc type, created on, action")
    public void user_will_be_able_to_see_organization_name_leis_name_org_type_doc_type_created_on_action() {
        approvalMatrixPageObject.checkifAllcolumns();
    }

    @And("^user will be able to see update button$")
    public void user_will_be_able_to_see_update_button() {
        approvalMatrixPageObject.checkifupdatebtn();
    }
    @When("^user searches for a approval matrix$")
    public void user_searches_for_a_approval_matrix(List<String> approvaMatrix)  {
        approvalMatrixPageObject.searchapprovalMatrix(approvaMatrix);
    }

    @Then("^corresponding search is shown on the listing page$")
    public void corresponding_search_is_shown_on_the_listing_page()  {
        approvalMatrixPageObject.check_searchedapprovalMatrix();
    }
    @Then("^check if create approval button is visible$")
    public void check_if_create_approval_button_is_visible()  {
        approvalMatrixPageObject.checkifcreateApprovalMatrixbtn();
    }

    @And("^when clicked, user redirects to the create screen$")
    public void when_clicked_user_redirects_to_the_create_screen() {
        approvalMatrixPageObject.clickcreatebtn();
        Assert.assertTrue(approvalMatrixCreatePageObject.getCreatenewapprovalmatrix_txt().isVisible());

    }
    @Then("^check if update button is visible$")
    public void check_if_update_button_is_visible() throws Throwable {
        approvalMatrixPageObject.checkifupdatebtn();
    }

    @And("^when clicked, user redirects to the update screen$")
    public void when_clicked_user_redirects_to_the_update_screen() throws Throwable {
        approvalMatrixPageObject.clickupdatebtn();
        Assert.assertTrue(approvalMatrixUpdatePageObject.getUpdate_approval_matrix_header_text().isVisible());

    }
}