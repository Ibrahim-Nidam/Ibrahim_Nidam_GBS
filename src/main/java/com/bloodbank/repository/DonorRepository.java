package com.bloodbank.repository;

import java.util.List;
import java.util.UUID;

import com.bloodbank.model.Donor;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;

public class DonorRepository {

    public void save(Donor donor){
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            em.persist(donor);
            tx.commit();
        } catch (Exception e) {
            if(tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }

    }

    public Donor findById(UUID userId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            Donor donor = em.find(Donor.class, userId);
            System.out.println("Donor: " + donor);
            if (donor != null) {
                System.out.println("Medical Conditions: " + donor.getMedicalConditions());
            }
            return donor;
        } finally {
            em.close();
        }
    }

    public void update(Donor donor){
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            em.merge(donor);
            tx.commit();
        } catch (Exception e) {
            if(tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    
    }

    public void delete(Donor donor){
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            Donor d = em.contains(donor) ? donor : em.merge(donor);
            em.remove(d);
            tx.commit();
        } catch (Exception e) {
            if(tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }

    }

    public List<Donor> findAll(){
        EntityManager em = JpaUtil.getEntityManager();

        try {
            TypedQuery<Donor> query = em.createQuery("SELECT d FROM Donor d", Donor.class);
            return query.getResultList();
        } finally {
            em.close();
        }
        
    }
}
