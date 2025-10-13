package com.bloodbank.service;

import com.bloodbank.model.Association;
import com.bloodbank.model.Donor;
import com.bloodbank.model.Receiver;
import com.bloodbank.model.enums.DonorStatus;
import com.bloodbank.model.enums.ReceiverPriority;
import com.bloodbank.model.enums.ReceiverState;
import com.bloodbank.repository.AssociationRepository;
import com.bloodbank.repository.DonorRepository;
import com.bloodbank.repository.JpaUtil;
import com.bloodbank.repository.ReceiverRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

public class AssociationService {
    private final AssociationRepository associationRepository = new AssociationRepository();
    private final DonorRepository donorRepository = new DonorRepository();
    private final ReceiverRepository receiverRepository = new ReceiverRepository();
    private final MatchingService matchingService = new MatchingService();
    private final ReceiverService receiverService = new ReceiverService();

    public List<Receiver> getWaitingReceivers() {
        return receiverRepository.findAll(null).stream()
                .filter(receiver -> receiver.getState() == ReceiverState.WAITING)
                .sorted((r1, r2) -> {
                    int p1 = getPriorityValue(r1.getPriority());
                    int p2 = getPriorityValue(r2.getPriority());
                    return Integer.compare(p1, p2);
                })
                .collect(Collectors.toList());
    }

    public List<Donor> getCompatibleAvailableDonors(Receiver receiver) {
        return donorRepository.findAll().stream()
                .filter(donor -> donor.getStatus() == DonorStatus.AVAILABLE)
                .filter(donor -> matchingService.isCompatible(donor, receiver))
                .collect(Collectors.toList());
    }

    public void createAssociation(UUID donorId, UUID receiverId) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Donor donor = donorRepository.findById(donorId);
            Receiver receiver = receiverRepository.findById(receiverId);

            if (donor == null || receiver == null) {
                throw new IllegalArgumentException("Donneur ou receveur introuvable.");
            }
            if (donor.getStatus() != DonorStatus.AVAILABLE) {
                throw new IllegalArgumentException("Le donneur n'est pas disponible.");
            }
            if (receiver.getState() != ReceiverState.WAITING) {
                throw new IllegalArgumentException("Le receveur n'est pas en attente.");
            }
            if (!matchingService.isCompatible(donor, receiver)) {
                throw new IllegalArgumentException("Le donneur n'est pas compatible avec le receveur.");
            }

            Association association = new Association();
            association.setDonor(donor);
            association.setReceiver(receiver);
            associationRepository.save(association);

            donor.setStatus(DonorStatus.UNAVAILABLE);
            donorRepository.update(donor);

            receiver.getAssociations().add(association);
            updateReceiverState(receiver);
            receiverRepository.update(receiver);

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

    public List<Association> getAllAssociations() {
        return associationRepository.findAll();
    }

    private void updateReceiverState(Receiver receiver) {
        int requiredDonors = getRequiredDonors(receiver.getPriority());
        int currentDonors = receiver.getAssociations().size();
        receiver.setState(currentDonors >= requiredDonors ? ReceiverState.SATISFIED : ReceiverState.WAITING);
    }

    private int getRequiredDonors(ReceiverPriority priority) {
        return switch (priority) {
            case CRITICAL -> 4;
            case URGENT -> 3;
            case NORMAL -> 1;
        };
    }

    private int getPriorityValue(ReceiverPriority priority) {
        return switch (priority) {
            case CRITICAL -> 1;
            case URGENT -> 2;
            case NORMAL -> 3;
        };
    }
}