package com.bloodbank.util;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public class EnvLoader {
    private static final Properties properties = new Properties();

    static{
        try (InputStream input = EnvLoader.class.getClassLoader().getResourceAsStream(".env")) {
            if(input != null){
                properties.load(input);
                properties.forEach((key, value) -> System.setProperty(key.toString(), value.toString()));
                System.out.println(".env charged with success !");
            } else{
                System.err.println(".env Not found !");
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static String get(String key){
        return properties.getProperty(key);
    }
}
