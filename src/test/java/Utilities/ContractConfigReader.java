package Utilities;

import java.io.FileInputStream;
import java.io.IOException;
import java.util.Properties;

public class ContractConfigReader {

    private static Properties properties;

    static {
        try {
            String path = "src/test/resources/contractConfig.properties";
            FileInputStream input = new FileInputStream(path);
            properties = new Properties();
            properties.load(input);
            input.close();
        } catch (IOException e) {
            e.printStackTrace();
            throw new RuntimeException("Could not load config.properties file");
        }
    }

    public static String getProperty(String key) {
        return properties.getProperty(key);
    }

}
