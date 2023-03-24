package stepDefinations.ApprovalMatrix;

import PageObjects.Approval.ApprovalMatrixCreatePageObject;
import PageObjects.Approval.ApprovalMatrixPageObject;
import PageObjects.Approval.ApprovalMatrixUpdatePageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;

import java.util.List;

public class ApprovalMatrixUpdateStep extends PageObject {
    ApprovalMatrixUpdatePageObject approvalMatrixUpdatePageObject;
    ApprovalMatrixCreatePageObject approvalMatrixCreatePageObject;
    ApprovalMatrixPageObject approvalMatrixPageObject;

    @Then("user clicks on the update button")
    public void user_clicks_on_the_update_button() {
        approvalMatrixPageObject.clickupdatebtn();
    }
    @Then("user will select document action and approval groups")
    public void user_will_select_document_action_and_approval_groups(List<String> documentAction, List<String> approvalGroups){
        approvalMatrixUpdatePageObject.typeDocumentActionandapprovalgroup(documentAction,approvalGroups);
//        approvalMatrixUpdatePageObject.typeDocumentAction(documentAction);
//        approvalMatrixUpdatePageObject.typeApprovalgroups(approvalGroups);
//        approvalMatrixUpdatePageObject.add_btn();
    }

    @And("user reaches on the update screen of the approval matrix")
    public void user_reaches_on_the_update_screen_of_the_approval_matrix() {

    }

    @And("user will submit")
    public void user_will_submit() {
        approvalMatrixUpdatePageObject.clickSubmit();
    }
}
