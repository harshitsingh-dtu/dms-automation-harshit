package stepDefinations.ApprovalMatrix;

import PageObjects.ApprovalMatrixCreatePageObject;
import PageObjects.ApprovalMatrixPageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;

public class ApprovalMatrixCreateStep extends PageObject {
    ApprovalMatrixCreatePageObject approvalMatrixCreatePageObject;
    ApprovalMatrixPageObject approvalMatrixPageObject;
    @Given("^User is on the create approval matrix screen$")
    public void user_is_on_the_create_approval_matrix_screen() throws Throwable {
        approvalMatrixPageObject.navigateToApprovalMatrixListingScreen();
        approvalMatrixPageObject.checkifcreateApprovalMatrixbtn();
        approvalMatrixPageObject.checkifcreateApprovalMatrixbtn();
        approvalMatrixPageObject.clickcreatebtn();
    }

    @Then("^User can see the organization filter and type into it$")
    public void user_can_see_the_organization_filter_and_type_into_it() throws Throwable {
        approvalMatrixCreatePageObject.checkiforganizationfilter_and_type();
    }

    @And("^User can see the LEIs filter and type into it$")
    public void user_can_see_the_leis_filter_and_type_into_it() throws Throwable {
        approvalMatrixCreatePageObject.checkifLEIsfilter_and_type();
    }

    @And("^User can see the Org type filter and type into it$")
    public void user_can_see_the_org_type_filter_and_type_into_it() throws Throwable {
        approvalMatrixCreatePageObject.checkifOrgtypefilter_and_type();
    }

    @And("^User can see the Doc type filter and type into it$")
    public void user_can_see_the_doc_type_filter_and_type_into_it() throws Throwable {
        approvalMatrixCreatePageObject.checkifDoctypefilter_and_type();
    }

    @And("^User can see the cancel button on the create approval matrix screen$")
    public void user_can_see_the_cancel_button_on_the_create_approval_matrix_screen() throws Throwable {
        approvalMatrixCreatePageObject.checkifcancalbtn();
    }

    @And("^User can see the submit button on the create approval matrix screen$")
    public void user_can_see_the_submit_button_on_the_create_approval_matrix_screen() throws Throwable {
        approvalMatrixCreatePageObject.checkifsubmitbtn();
    }
    @And("^User can see and click the submit button on the create approval matrix screen$")
    public void user_can_see_and_click_the_submit_button_on_the_create_approval_matrix_screen() throws Throwable {
        approvalMatrixCreatePageObject.checkifsubmitbtn();
        approvalMatrixCreatePageObject.click_next_btn();
    }
}
