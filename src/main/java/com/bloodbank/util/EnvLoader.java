package com.bloodbank.util;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Properties;

public class EnvLoader {
    private static final Properties properties = new Properties();

    static {
        String envPath = System.getProperty("user.dir") + "/.env";
        try (InputStream input = Files.newInputStream(Paths.get(envPath))) {
            properties.load(input);
            properties.forEach((key, value) -> System.setProperty(key.toString(), value.toString()));
            System.out.println(".env loaded from: " + envPath);
        } catch (IOException e) {
            System.err.println("⚠️ Failed to load .env file at: " + envPath);
        }
    }

    public static String get(String key) {
        String value = properties.getProperty(key, System.getProperty(key));
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalStateException("❌ Missing required environment variable: " + key);
        }
        return value;
    }
}