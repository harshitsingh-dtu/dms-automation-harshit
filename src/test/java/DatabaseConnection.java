import Utilities.ConfigFileReader;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DatabaseConnection {

    public static void main(String[] args) throws Exception {
        ConfigFileReader configFileReader=new ConfigFileReader();
        Class.forName("org.postgresql.Driver");
        Connection connection = DriverManager.getConnection(configFileReader.getDataFromConfigFile("db.url"),configFileReader.getDataFromConfigFile("db.user") ,configFileReader.getDataFromConfigFile("db.password"));
        System.out.println("connection with postgresql: " + connection);

        PreparedStatement stmt = connection.prepareStatement("SELECT org_type_value FROM organisation_type");
        ResultSet rs = stmt.executeQuery();

        while (rs.next()) {

            String strOrgDesc = rs.getString("org_type_value");
            System.out.println(strOrgDesc);
            System.out.println("Connection established");

        }

    }
}
