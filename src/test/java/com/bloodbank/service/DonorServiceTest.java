package com.bloodbank.service;

import com.bloodbank.model.Donor;
import com.bloodbank.model.enums.BloodGroup;
import com.bloodbank.model.enums.DonorStatus;
import com.bloodbank.model.enums.Rhesus;
import com.bloodbank.model.enums.Sex;
import com.bloodbank.repository.DonorRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import java.time.LocalDate;
import java.util.UUID;
import static org.junit.jupiter.api.Assertions.*;

public class DonorServiceTest {
    private final DonorService donorService = new DonorService();
    private final DonorRepository donorRepository = new DonorRepository();

    @BeforeEach
    public void setUp() {
        System.setProperty("DB_USER", "sa");
        System.setProperty("DB_PASS", "");
    }

    @Test
    public void testNonEligibleByAge() {
        Donor donor = new Donor();
        donor.setFirstName("John");
        donor.setLastName("Doe");
        donor.setCin(UUID.randomUUID().toString().substring(0, 10));
        donor.setSex(Sex.MALE);
        donor.setDayOfBirth(LocalDate.now().minusYears(70));
        donor.setBloodGroup(BloodGroup.A);
        donor.setRhesus(Rhesus.POSITIVE);
        donor.setWeight(70.0);

        try {
            donorService.addDonor(donor);
            assertEquals(DonorStatus.INELIGIBLE, donor.getStatus());
            assertNotNull(donor.getId(), "Donor should have an ID after being saved");
        } finally {
            // Clean up: delete the donor after test
            if (donor.getId() != null) {
                Donor savedDonor = donorRepository.findById(donor.getId());
                if (savedDonor != null) {
                    donorService.deleteDonor(savedDonor);
                }
            }
        }
    }

    @Test
    public void testNonEligibleByWeight() {
        Donor donor = new Donor();
        donor.setFirstName("Jane");
        donor.setLastName("Doe");
        donor.setCin(UUID.randomUUID().toString().substring(0, 10));
        donor.setSex(Sex.FEMALE);
        donor.setDayOfBirth(LocalDate.now().minusYears(30));
        donor.setBloodGroup(BloodGroup.B);
        donor.setRhesus(Rhesus.NEGATIVE);
        donor.setWeight(40.0); // Too low

        try {
            donorService.addDonor(donor);
            assertEquals(DonorStatus.INELIGIBLE, donor.getStatus());
            assertNotNull(donor.getId(), "Donor should have an ID after being saved");
        } finally {
            // Clean up: delete the donor after test
            if (donor.getId() != null) {
                Donor savedDonor = donorRepository.findById(donor.getId());
                if (savedDonor != null) {
                    donorService.deleteDonor(savedDonor);
                }
            }
        }
    }

    @Test
    public void testEligibleDonor() {
        Donor donor = new Donor();
        donor.setFirstName("Alice");
        donor.setLastName("Smith");
        donor.setCin(UUID.randomUUID().toString().substring(0, 10));
        donor.setSex(Sex.FEMALE);
        donor.setDayOfBirth(LocalDate.now().minusYears(25));
        donor.setBloodGroup(BloodGroup.O);
        donor.setRhesus(Rhesus.POSITIVE);
        donor.setWeight(60.0);

        try {
            donorService.addDonor(donor);
            assertEquals(DonorStatus.AVAILABLE, donor.getStatus());
            assertNotNull(donor.getId(), "Donor should have an ID after being saved");
        } finally {
            // Clean up: delete the donor after test
            if (donor.getId() != null) {
                Donor savedDonor = donorRepository.findById(donor.getId());
                if (savedDonor != null) {
                    donorService.deleteDonor(savedDonor);
                }
            }
        }
    }
}