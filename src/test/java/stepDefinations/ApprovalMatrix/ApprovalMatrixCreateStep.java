package stepDefinations.ApprovalMatrix;

import PageObjects.Approval.ApprovalMatrixCreatePageObject;
import PageObjects.Approval.ApprovalMatrixPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

public class ApprovalMatrixCreateStep extends PageObject {
    ApprovalMatrixCreatePageObject approvalMatrixCreatePageObject;
    ApprovalMatrixPageObject approvalMatrixPageObject;
    @Given("User is on the create approval matrix screen")
    public void user_is_on_the_create_approval_matrix_screen()  {
        approvalMatrixPageObject.navigateToApprovalMatrixListingScreen();
        approvalMatrixPageObject.checkifcreateApprovalMatrixbtn();
        Assert.assertTrue(approvalMatrixPageObject.getCreate_btn().isVisible());
        approvalMatrixPageObject.clickcreatebtn();
        Assert.assertTrue(approvalMatrixCreatePageObject.getCreatenewapprovalmatrix_txt().isVisible());
    }

    @Then("user can see and able to fill organization filter,LEI filter,org type filter,doc type filter in all the fields")
    public void user_will_perform_actionsthen_user_can_see_and_able_to_fill_in_all_the_fields(DataTable table)  {
        approvalMatrixCreatePageObject.checkiforganizationfilter_and_type(table);
        approvalMatrixCreatePageObject.checkifDoctypefilter_and_type(table);
        approvalMatrixCreatePageObject.checkifLEIsfilter_and_type(table);
        approvalMatrixCreatePageObject.checkifOrgtypefilter_and_type(table);




    }


    @And("^User can see the cancel button on the create approval matrix screen$")
    public void user_can_see_the_cancel_button_on_the_create_approval_matrix_screen() {
        approvalMatrixCreatePageObject.checkifcancalbtn();
    }

    @And("^User can see the submit button on the create approval matrix screen$")
    public void user_can_see_the_submit_button_on_the_create_approval_matrix_screen() {
        approvalMatrixCreatePageObject.checkifsubmitbtn();
    }
    @And("^User can see and click the next button on the create approval matrix screen$")
    public void user_can_see_and_click_the_next_button_on_the_create_approval_matrix_screen()  {
        approvalMatrixCreatePageObject.checkifsubmitbtn();
        approvalMatrixCreatePageObject.click_next_btn();
    }
    @Then("^User will search for the approval group to be removed from approval matrix and remove it$")
    public void user_will_search_for_the_approval_group_to_be_removed_from_approval_matrix_and_remove_it(DataTable table) {
        approvalMatrixCreatePageObject.remove_approval_group(table);
    }
}