import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DatabaseConnection {
    public static void main(String[] args) throws Exception {

        Class.forName("org.postgresql.Driver");
        Connection connection = DriverManager.getConnection("jdbc:postgresql://sco-trent.c4k7jkgx6ik6.ap-south-1.rds.amazonaws.com:5432/osttra_dms_organisation", "postgres", "Trent#poc1234");
        System.out.println("connection with postgresql: " + connection);

        PreparedStatement stmt = connection.prepareStatement("SELECT * FROM organisation_type where org_type_value = 'PB' ");
        ResultSet rs = stmt.executeQuery();

        while (rs.next()) {

            String strOrgDesc = rs.getString("org_type_desc");
            System.out.println(strOrgDesc);

        }

    }
}
