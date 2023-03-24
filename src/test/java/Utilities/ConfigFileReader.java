package Utilities;

import net.serenitybdd.core.environment.EnvironmentSpecificConfiguration;
import net.thucydides.core.environment.SystemEnvironmentVariables;
import net.thucydides.core.util.EnvironmentVariables;

import java.io.File;
import java.io.IOException;
import java.util.Properties;

public class ConfigFileReader {
    File configFile = new File("src/test/resources/serenity.conf");
    Properties prop = new Properties();
    public String readConfigFile(String data) throws IOException {
        java.io.FileReader reader = new java.io.FileReader(configFile);
        prop.load(reader);
        return prop.getProperty(data);
    }
    public String getDataFromConfigFile(String data){
        EnvironmentVariables objEnvVar1 = SystemEnvironmentVariables.createEnvironmentVariables();
        String value= EnvironmentSpecificConfiguration.from(objEnvVar1).getProperty(data);
        return value;
    }
}
