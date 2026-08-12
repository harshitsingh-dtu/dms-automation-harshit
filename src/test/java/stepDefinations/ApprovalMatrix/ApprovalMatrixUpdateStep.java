package stepDefinations.ApprovalMatrix;

import PageObjects.Approval.ApprovalMatrixCreatePageObject;
import PageObjects.Approval.ApprovalMatrixPageObject;
import PageObjects.Approval.ApprovalMatrixUpdatePageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.List;

public class ApprovalMatrixUpdateStep extends PageObject {
    ApprovalMatrixUpdatePageObject approvalMatrixUpdatePageObject;
    ApprovalMatrixCreatePageObject approvalMatrixCreatePageObject;
    ApprovalMatrixPageObject approvalMatrixPageObject;

    @Then("user clicks on the update button")
    public void user_clicks_on_the_update_button() {
        approvalMatrixPageObject.clickupdatebtn();
    }
    @Then("User click on seqential sequence")
    public void user_clicks_on_the_sequential_button() {
        approvalMatrixPageObject.clicksequenctialbtn();
    }

    @When("^User validates the org type and clicks on Update button$")
    public void user_validate_OrgType(List<String> approvalMatrix)  {
        approvalMatrixPageObject.searchAndValidateOrgType(approvalMatrix);
    }

    @When("^user validates the update approval matrix screen$")
    public void user_validate_Update_Approval_matrix()  {
        Assert.assertTrue(approvalMatrixPageObject.getUpdateApprovalMatrix().isVisible());
    }
    @When("^user validates the approval matrix screen$")
    public void user_validate_Approval_matrix()  {
        Assert.assertTrue(approvalMatrixPageObject.getApprovalMatrixScreen().waitUntilVisible().isVisible());
    }
    @When("^user will click on submit button on Approval matrix Confirmation screen$")
    public void click_Submit_button()  {
        Assert.assertTrue(approvalMatrixPageObject.getSubmitButton_Matrix().waitUntilVisible().isVisible());
        approvalMatrixPageObject.getSubmitButton_Matrix().click();
    }
    @When("^user validates the Approval group warning message$")
    public void user_validate_approvalGroupWarningMessage()  {
        Assert.assertTrue(approvalMatrixPageObject.getApprovalGroupWarningMessage().isVisible());
    }

    @Then("^User validates the approval matrix information$")
    public void user_validates_approval_matrix_information(DataTable table) {
        Assert.assertTrue(approvalMatrixUpdatePageObject.getOrganisation_name().isVisible());
        Assert.assertTrue(approvalMatrixUpdatePageObject.getLEI_name().isVisible());
        Assert.assertTrue(approvalMatrixUpdatePageObject.getOrgtype_name().isVisible());
        Assert.assertTrue(approvalMatrixUpdatePageObject.getDoctype_name().isVisible());
        Assert.assertTrue(approvalMatrixUpdatePageObject.validateApprovalMatrixInfo(table));
    }

    @And("^User validates the document action dropdown$")
    public void user_validate_document_action_dropdown() {
        Assert.assertTrue(approvalMatrixUpdatePageObject.getDocumentAction_filter_txt().isVisible());
    }

    @Then("user will select document action and approval groups")
    public void user_will_select_document_action_and_approval_groups(DataTable table){
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        approvalMatrixUpdatePageObject.DocumentActionandapprovalgroup(table);
    }

    @Then("user ensures {string} column is added in Approval Matrix")
    public void user_ensures_sequence_column_is_added(String sequenceLabel){
        approvalMatrixUpdatePageObject.ensureSequenceColumnExists(sequenceLabel);
    }

    @Then("user will select document action and approval groups on DF")
    public void user_will_select_document_action_and_approval_groups_on_DF(DataTable table){
        approvalMatrixUpdatePageObject.DocumentActionandapprovalgroupUpdate(table);
    }

    @Then("user will select document action and update the approval groups")
    public void user_will_select_document_action_and_update_the_approval_groups(DataTable table){
        approvalMatrixUpdatePageObject.DocumentActionandapprovalgroupUpdate(table);
    }

    @Then("user will select document action and update the approval groups in approval matrix")
    public void user_will_select_document_action_and_update_the_approval_groups_in_approval_matrix(DataTable table){
        approvalMatrixUpdatePageObject.DocumentActionandapprovalgroupUpdateAgain(table);
    }

    @And("user reaches on the update screen of the approval matrix")
    public void user_reaches_on_the_update_screen_of_the_approval_matrix() {
        Assert.assertTrue(approvalMatrixUpdatePageObject.getUpdate_approval_matrix_header_text().isVisible());

    }

    @And("user will click on Submit button of confirmation pop-up")
    public void confirmation_Submit_popUp() {
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        evaluateJavascript("arguments[0].click();", approvalMatrixUpdatePageObject.getConfirmation_submit_btn());
        withAction().pause(Duration.ofSeconds(3)).build().perform();
    }
    @And("user will click on Confirm button of confirmation pop-up")
    public void confirmation_Confirm_popUp() {
        Assert.assertTrue(approvalMatrixUpdatePageObject.getRenameConfirmationConfirmBtn().waitUntilVisible().isVisible());
        evaluateJavascript("arguments[0].click();", approvalMatrixUpdatePageObject.getRenameConfirmationConfirmBtn());
        withAction().pause(Duration.ofSeconds(3)).build().perform();
    }

    @And("User validates for the updated Approval group name in Approval matrix")
    public void user_validates_the_approval_GroupName(String ApprovalGroupName) {
        ((JavascriptExecutor)getDriver()).executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", approvalMatrixUpdatePageObject.getApprovalGroupName());
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        evaluateJavascript("arguments[0].click();", approvalMatrixUpdatePageObject.getApprovalGroupName());
        approvalMatrixUpdatePageObject.getApprovalGroupName().sendKeys(Keys.BACK_SPACE,ApprovalGroupName);
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertEquals(ApprovalGroupName,approvalMatrixUpdatePageObject.getDropDownList().getText());
    }
    @Then("Add a deleted approval group in approval matrix to check whether it is still present")
    public void user_will_select_document_action_and_for_deleted_approval_groups(DataTable table) {
        approvalMatrixUpdatePageObject.DocumentActionAndDeletedApprovalgroup(table);
    }

    @And("user will click on Apply All button")
    public void userWillClickOnApplyAllButton() {
        evaluateJavascript("arguments[0].click();", approvalMatrixUpdatePageObject.getApply_all_button());

    }

    @Then("user validate that approval group has been selected for all the action type")
    public void userValidateThatApprovalGroupHasBeenSelectedForAllTheActionType(DataTable table) {
        approvalMatrixUpdatePageObject.Apply_All_Approval_group(table);
    }

    @Then("user clears the approval groups to reset data")
    public void userClearsTheApprovalGroupsToResetData(DataTable table) {
        approvalMatrixUpdatePageObject.clearApprovalGroups(table);
    }

    @And("user click on Sequential checkbox")
    public void userClickOnSequentialCheckbox() {
        approvalMatrixUpdatePageObject.getSequential_radioBox().waitUntilPresent();
        evaluateJavascript("arguments[0].click();", approvalMatrixUpdatePageObject.getSequential_radioBox());
    }

    @And("User click on confirm button")
    public void userClickOnConfirmButton() {
        Assert.assertTrue(approvalMatrixUpdatePageObject.getConfirm_button().waitUntilVisible().isVisible());
        evaluateJavascript("arguments[0].click();", approvalMatrixUpdatePageObject.getConfirm_button());
    }    @And("^User validates Submit button is disabled$")
    public void user_validates_submit_button_is_disabled() {
        approvalMatrixUpdatePageObject.getSubmit_btn().waitUntilVisible();
        // This allows the JS on the page a few seconds to finish its logic
        waitForCondition().until(driver ->
                !approvalMatrixUpdatePageObject.getSubmit_btn().isEnabled()
        );
        Assert.assertFalse("The Submit button is expected to be disabled, but it was enabled.",
                approvalMatrixUpdatePageObject.getSubmit_btn().isEnabled());
    }
}