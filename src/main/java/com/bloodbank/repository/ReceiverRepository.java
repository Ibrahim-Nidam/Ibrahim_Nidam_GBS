package com.bloodbank.repository;

import com.bloodbank.model.Receiver;
import com.bloodbank.model.enums.ReceiverPriority;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;

import java.util.List;
import java.util.UUID;

public class ReceiverRepository {

    public void create(Receiver receiver) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction transaction = em.getTransaction();
        try {
            transaction.begin();
            em.persist(receiver);
            transaction.commit();
        } catch (Exception e) {
            if (transaction.isActive()) {
                transaction.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public Receiver findById(UUID id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            Receiver receiver = em.find(Receiver.class, id);
            if (receiver != null) {
                receiver.getAssociations().size();
            }
            return receiver;
        } finally {
            em.close();
        }
    }

    public List<Receiver> findAll(ReceiverPriority priority) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            String jpql = "SELECT r FROM Receiver r";
            if (priority != null) {
                jpql += " WHERE r.priority = :priority";
            }
            jpql += " ORDER BY CASE r.priority " +
                    "WHEN 'CRITICAL' THEN 1 " +
                    "WHEN 'URGENT' THEN 2 " +
                    "WHEN 'NORMAL' THEN 3 " +
                    "ELSE 4 END";
            TypedQuery<Receiver> query = em.createQuery(jpql, Receiver.class);
            if (priority != null) {
                query.setParameter("priority", priority);
            }
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public void update(Receiver receiver) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction transaction = em.getTransaction();
        try {
            transaction.begin();
            em.merge(receiver);
            transaction.commit();
        } catch (Exception e) {
            if (transaction.isActive()) {
                transaction.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public void delete(UUID id) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction transaction = em.getTransaction();
        try {
            transaction.begin();
            Receiver receiver = em.find(Receiver.class, id);
            if (receiver != null) {
                em.remove(receiver);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction.isActive()) {
                transaction.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }
}