package com.bloodbank.util;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public class EnvLoader {
    private static final Properties properties = new Properties();

    static {
        // Load from classpath (src/main/resources/.env)
        try (InputStream input = EnvLoader.class.getClassLoader().getResourceAsStream(".env")) {
            if (input == null) {
                System.err.println("⚠️ .env file not found in classpath");
            } else {
                properties.load(input);
                properties.forEach((key, value) ->
                        System.setProperty(key.toString(), value.toString()));
                System.out.println("✅ .env loaded successfully from classpath");
            }
        } catch (IOException e) {
            System.err.println("⚠️ Failed to load .env file: " + e.getMessage());
        }
    }

    public static String get(String key) {
        String value = properties.getProperty(key);
        if (value == null || value.trim().isEmpty()) {
            value = System.getProperty(key);
        }
        if (value == null || value.trim().isEmpty()) {
            value = System.getenv(key);
        }

        if (value == null || value.trim().isEmpty()) {
            throw new IllegalStateException("❌ Missing required environment variable: " + key);
        }
        return value.trim();
    }
}