package com.bloodbank.util;

import com.bloodbank.repository.JpaUtil;

import jakarta.persistence.EntityManager;

public class JpaUtilTest {
    public static void main(String[] args){
        EntityManager em = JpaUtil.getEntityManager();
        if(em != null && em.isOpen()){
            System.out.println("Connexion JPA -> PostgreSQL success.");
        } else{
            System.out.println("Connection failed.");
        }
        JpaUtil.close();
    }
}
