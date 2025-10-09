package com.bloodbank.repository;

import com.bloodbank.util.EnvLoader;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JpaUtil {
    private static EntityManagerFactory emf;

    static {
        try {
            String dbUser = EnvLoader.get("DB_USER");
            String dbPass = EnvLoader.get("DB_PASS");
            if (dbUser == null || dbPass == null) {
                throw new IllegalStateException("Database credentials (DB_USER or DB_PASS) are missing.");
            }
            System.setProperty("DB_USER", dbUser);
            System.setProperty("DB_PASS", dbPass);

            emf = Persistence.createEntityManagerFactory("BloodBankPU");
            System.out.println("JPA EntityManagerFactory initialized successfully.");
        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("Failed to initialize JPA EntityManagerFactory: " + e.getMessage(), e);
        }
    }

    public static EntityManager getEntityManager(String persistenceUnitName) {
        if (emf == null) {
            throw new IllegalStateException("EntityManagerFactory is not initialized for " + persistenceUnitName);
        }
        return emf.createEntityManager();
    }

    public static EntityManager getEntityManager() {
        return getEntityManager("BloodBankPU");
    }

    public static void close() {
        if (emf != null && emf.isOpen()) {
            emf.close();
            System.out.println("JPA EntityManagerFactory closed.");
        }
    }
}