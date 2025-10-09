package com.bloodbank.util;

import jakarta.persistence.EntityManager;
import org.junit.jupiter.api.Test;

import com.bloodbank.repository.JpaUtil;

import static org.junit.jupiter.api.Assertions.*;

public class JpaUtilTest {

    @Test
    public void testEntityManagerConnection() {
        System.setProperty("DB_USER", "sa");
        System.setProperty("DB_PASS", "");
        EntityManager em = JpaUtil.getEntityManager("TestBloodBankPU");
        assertNotNull(em, "EntityManager should not be null");
        assertTrue(em.isOpen(), "EntityManager should be open");
        System.out.println("Connexion JPA -> H2 success.");
        JpaUtil.close();
    }
}