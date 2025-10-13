package com.bloodbank.service;

import com.bloodbank.model.Association;
import com.bloodbank.model.Donor;
import com.bloodbank.model.Receiver;
import com.bloodbank.model.enums.BloodGroup;
import com.bloodbank.model.enums.DonorStatus;
import com.bloodbank.model.enums.ReceiverPriority;
import com.bloodbank.model.enums.ReceiverState;
import com.bloodbank.model.enums.Rhesus;
import com.bloodbank.repository.AssociationRepository;
import com.bloodbank.repository.DonorRepository;
import com.bloodbank.repository.JpaUtil;
import com.bloodbank.repository.ReceiverRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

import java.util.*;
import java.util.stream.Collectors;

public class AssociationService {
    private final AssociationRepository associationRepository = new AssociationRepository();
    private final DonorRepository donorRepository = new DonorRepository();
    private final ReceiverRepository receiverRepository = new ReceiverRepository();
    private final MatchingService matchingService = new MatchingService();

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
        List<Donor> compatibleDonors = donorRepository.findAll().stream()
                .filter(donor -> donor.getStatus() == DonorStatus.AVAILABLE)
                .filter(donor -> matchingService.isCompatible(donor, receiver))
                .collect(Collectors.toList());

        // Sort by compatibility score (least rare/valuable first)
        return sortDonorsByCompatibility(compatibleDonors, receiver);
    }

    /**
     * Sorts donors by compatibility, prioritizing less rare blood types first
     * Logic: Universal donors (O-) and exact matches go first, rare types (AB-) go last
     */
    private List<Donor> sortDonorsByCompatibility(List<Donor> donors, Receiver receiver) {
        return donors.stream()
                .sorted((d1, d2) -> {
                    int score1 = calculateCompatibilityScore(d1, receiver);
                    int score2 = calculateCompatibilityScore(d2, receiver);
                    return Integer.compare(score1, score2);
                })
                .collect(Collectors.toList());
    }

    /**
     * Calculate compatibility score - LOWER score means HIGHER priority (use first)
     * We want to use less rare blood types first, saving rare types for those who need them
     */
    private int calculateCompatibilityScore(Donor donor, Receiver receiver) {
        BloodGroup donorGroup = donor.getBloodGroup();
        Rhesus donorRhesus = donor.getRhesus();
        BloodGroup receiverGroup = receiver.getBloodGroupNeeded();
        Rhesus receiverRhesus = receiver.getRhesusNeeded();

        // Exact match gets priority (lowest score)
        if (donorGroup == receiverGroup && donorRhesus == receiverRhesus) {
            return 0;
        }

        // O- is universal donor but very rare, so we use it before AB- (which is even rarer)
        // but after exact matches and other compatible types
        if (donorGroup == BloodGroup.O && donorRhesus == Rhesus.NEGATIVE) {
            return 10; // Medium priority
        }

        // AB- is the rarest and should be saved for AB receivers
        if (donorGroup == BloodGroup.AB && donorRhesus == Rhesus.NEGATIVE) {
            return 100; // Lowest priority (highest score = use last)
        }

        // AB+ can only give to AB+, so if compatible, use it
        if (donorGroup == BloodGroup.AB && donorRhesus == Rhesus.POSITIVE) {
            return 90; // Very low priority
        }

        // Other negative types are relatively rare
        if (donorRhesus == Rhesus.NEGATIVE) {
            // A-, B- are moderately rare
            if (donorGroup == BloodGroup.A || donorGroup == BloodGroup.B) {
                return 50;
            }
        }

        // Positive types are more common, use them preferentially
        if (donorRhesus == Rhesus.POSITIVE) {
            return 5;
        }

        return 20; // Default middle priority
    }

    /**
     * Create multiple associations at once
     */
    public void createAssociations(List<UUID> donorIds, UUID receiverId) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();

            Receiver receiver = receiverRepository.findById(receiverId);
            if (receiver == null) {
                throw new IllegalArgumentException("Receveur introuvable.");
            }
            if (receiver.getState() != ReceiverState.WAITING) {
                throw new IllegalArgumentException("Le receveur n'est pas en attente.");
            }

            int requiredDonors = getRequiredDonors(receiver.getPriority());
            int currentDonors = receiver.getAssociations().size();
            int remainingNeeded = requiredDonors - currentDonors;

            if (remainingNeeded <= 0) {
                throw new IllegalArgumentException("Le receveur a déjà tous les donneurs requis.");
            }

            if (donorIds.size() > remainingNeeded) {
                throw new IllegalArgumentException(
                        String.format("Trop de donneurs sélectionnés. Il reste %d donneur(s) nécessaire(s).", remainingNeeded)
                );
            }

            // Process each donor
            for (UUID donorId : donorIds) {
                Donor donor = donorRepository.findById(donorId);

                if (donor == null) {
                    throw new IllegalArgumentException("Donneur introuvable: " + donorId);
                }
                if (donor.getStatus() != DonorStatus.AVAILABLE) {
                    throw new IllegalArgumentException(
                            String.format("Le donneur %s %s n'est pas disponible.", donor.getFirstName(), donor.getLastName())
                    );
                }
                if (!matchingService.isCompatible(donor, receiver)) {
                    throw new IllegalArgumentException(
                            String.format("Le donneur %s %s n'est pas compatible avec le receveur.",
                                    donor.getFirstName(), donor.getLastName())
                    );
                }

                // Create association
                Association association = new Association();
                association.setDonor(donor);
                association.setReceiver(receiver);
                associationRepository.save(association);

                // Update donor status
                donor.setStatus(DonorStatus.UNAVAILABLE);
                donorRepository.update(donor);

                // Add to receiver's associations
                receiver.getAssociations().add(association);
            }

            // Update receiver state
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

    public void createAssociation(UUID donorId, UUID receiverId) {
        createAssociations(Collections.singletonList(donorId), receiverId);
    }

    public List<Association> getAllAssociations() {
        return associationRepository.findAll();
    }

    public Receiver getReceiverById(UUID id) {
        return receiverRepository.findById(id);
    }

    public int getRemainingDonorsNeeded(Receiver receiver) {
        int required = getRequiredDonors(receiver.getPriority());
        int current = receiver.getAssociations().size();
        return Math.max(0, required - current);
    }

    private void updateReceiverState(Receiver receiver) {
        int requiredDonors = getRequiredDonors(receiver.getPriority());
        int currentDonors = receiver.getAssociations().size();
        receiver.setState(currentDonors >= requiredDonors ? ReceiverState.SATISFIED : ReceiverState.WAITING);
    }

    public int getRequiredDonors(ReceiverPriority priority) {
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