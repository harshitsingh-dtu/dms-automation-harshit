package stepDefinations.ApprovalMatrix;

import PageObjects.Approval.ApprovalMatrixCreatePageObject;
import PageObjects.Approval.ApprovalMatrixPageObject;
import PageObjects.Approval.ApprovalMatrixUpdatePageObject;
import com.beust.ah.A;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.util.List;

public class ApprovalMatrixUpdateStep extends PageObject {
    ApprovalMatrixUpdatePageObject approvalMatrixUpdatePageObject;
    ApprovalMatrixCreatePageObject approvalMatrixCreatePageObject;
    ApprovalMatrixPageObject approvalMatrixPageObject;

    @Then("user clicks on the update button")
    public void user_clicks_on_the_update_button() {
        approvalMatrixPageObject.clickupdatebtn();
    }
    @When("^User validates the org type and clicks on Update button$")
    public void user_validate_OrgType(List<String> approvalMatrix)  {
        approvalMatrixPageObject.searchAndValidateOrgType(approvalMatrix);
    }

    @When("^user validates the update approval matrix screen$")
    public void user_validate_Update_Approval_matrix()  {
        Assert.assertTrue(approvalMatrixPageObject.getCreate_btn().isVisible());
    }
    @When("^user validates the approval matrix screen$")
    public void user_validate_Approval_matrix()  {
        approvalMatrixPageObject.getApprovalMatrixScreen().waitUntilVisible();
        Assert.assertTrue(approvalMatrixPageObject.getApprovalMatrixScreen().isVisible());
    }
    @When("^user validates the Approval group warning message$")
    public void user_validate_approvalGroupWarningMessage()  {
        Assert.assertTrue(approvalMatrixPageObject.getApprovalGroupWarningMessage().isVisible());
    }

    @Then("^User will see approval matrix information$")
    public void user_will_see_approval_matrix_information() {
        Assert.assertTrue(approvalMatrixUpdatePageObject.getOrganisation_name().isVisible());
        Assert.assertTrue(approvalMatrixUpdatePageObject.getLEIs_name().isVisible());
        Assert.assertTrue(approvalMatrixUpdatePageObject.getOrgtype_name().isVisible());
        Assert.assertTrue(approvalMatrixUpdatePageObject.getDoctype_name().isVisible());

    }

    @And("^User will see document action dropdown$")
    public void user_will_see_document_action_dropdown() {
        Assert.assertTrue(approvalMatrixUpdatePageObject.getDocumentAction_filter_txt().isVisible());
        Assert.assertTrue(approvalMatrixUpdatePageObject.getDocumentAction_filter().isVisible());

    }

    @And("^User will see approval groups dropdown$")
    public void user_will_see_approval_groups_dropdown() {
        Assert.assertTrue(approvalMatrixUpdatePageObject.getApprovalGroups_filter_txt().isVisible());
        Assert.assertTrue(approvalMatrixUpdatePageObject.getApprovalGroups_filter().isVisible());
    }
    @Then("user will select document action and approval groups")
    public void user_will_select_document_action_and_approval_groups(DataTable table){
        approvalMatrixUpdatePageObject.typeDocumentActionandapprovalgroup(table);
//        approvalMatrixUpdatePageObject.typeDocumentAction(documentAction);
//        approvalMatrixUpdatePageObject.typeApprovalgroups(approvalGroups);
//        approvalMatrixUpdatePageObject.add_btn();
    }

    @And("user reaches on the update screen of the approval matrix")
    public void user_reaches_on_the_update_screen_of_the_approval_matrix() {
        Assert.assertTrue(approvalMatrixUpdatePageObject.getUpdate_approval_matrix_header_text().isVisible());

    }

    @And("user will submit")
    public void user_will_submit() {
        approvalMatrixUpdatePageObject.clickSubmit();
    }
}