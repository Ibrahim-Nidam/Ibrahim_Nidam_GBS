package com.bloodbank.repository;

import com.bloodbank.model.Association;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;

import java.util.List;

public class AssociationRepository {

    public void save(Association association) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(association);
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public List<Association> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<Association> query = em.createQuery("SELECT a FROM Association a", Association.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
}