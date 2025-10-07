package com.bloodbank.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JpaUtil {
    private static EntityManagerFactory emf;

    static {
        try{

            com.bloodbank.util.EnvLoader.get("DB_USER");
            emf = Persistence.createEntityManagerFactory("BloodBankPU");
            System.out.println("Entity manager instanced correctly");

        } catch(Exception e){
            System.err.println("Error initialization of entity manager factor : " + e.getMessage());
            e.printStackTrace();
        }
    }

    public static EntityManager getEntityManager(){
        return emf.createEntityManager();
    }

    public static void close(){
        if(emf != null && emf.isOpen()){
            emf.close();
        }
    }
}
