package PageObjects.DMS_PHASE2PageObject;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;

import java.util.List;
import java.util.WeakHashMap;

@Data
@Slf4j
public class DMS_1549_As_a_user_I_should_be_able_to_assign_a_role_to_any_Org_user_on_DocType_levelPageObject extends PageObject {
    @FindBy(xpath = "//div[@role='presentation']")
    private WebElementFacade rolemapping_dropdown_list;
    @FindBy(xpath ="//input[@placeholder='Select Role']")
    private WebElementFacade  roleMapping;
    @FindBy(xpath = "//div[@class='profile-icon']")
    private WebElementFacade Profileicon;
    @FindBy(xpath = "(//div[text()='Organisation name']//following-sibling::div")
    private WebElementFacade UserOrganisationName;


    public void check_DN_roles(List<String> userRolesList){
        try{
            withAction().moveToElement(roleMapping).click().build().perform();
            log.info(rolemapping_dropdown_list.getText());
            for (int begin=1;begin<userRolesList.size();begin++){
                if (rolemapping_dropdown_list.getText().contains(userRolesList.get(begin))){
                    continue;
                }
                else {
                    Assert.fail();
                }
            }
        }catch (Exception e){
            log.error("the following expection faced"+ e);
        }
    }
    public void check_4W_roles(List<String> userRolesList){
        try{
            withAction().moveToElement(roleMapping).click().build().perform();
            log.info(rolemapping_dropdown_list.getText());
            for (int begin=1;begin<userRolesList.size();begin++){
                if (rolemapping_dropdown_list.getText().contains(userRolesList.get(begin))){
                    continue;
                }
                else {
                    Assert.fail();
                }
            }
        }catch (Exception e){
            log.error("the following expection faced"+ e);
        }
    }
    public void check_admin_roles(List<String> userRolesList){
        try{
           if (UserOrganisationName.getText().equalsIgnoreCase("Osttra")){
               withAction().moveToElement(roleMapping).click().build().perform();
               log.info(rolemapping_dropdown_list.getText());
               for (int begin=1;begin<userRolesList.size();begin++){
                   if (rolemapping_dropdown_list.getText().contains(userRolesList.get(begin))){
                       continue;
                   }
               }
            }

        }catch (Exception e){
            Assert.fail();
            log.error("the following expection faced"+ e);
        }
    }
}
