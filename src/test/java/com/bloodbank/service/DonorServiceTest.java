package com.bloodbank.service;

import com.bloodbank.model.Donor;
import com.bloodbank.model.enums.BloodGroup;
import com.bloodbank.model.enums.DonorStatus;
import com.bloodbank.model.enums.Rhesus;
import com.bloodbank.model.enums.Sex;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import java.time.LocalDate;
import java.util.UUID;
import static org.junit.jupiter.api.Assertions.*;

public class DonorServiceTest {
    private final DonorService donorService = new DonorService();

    @BeforeEach
    public void setUp() {
        // Clear database or use unique CIN for each test
        System.setProperty("DB_USER", "sa");
        System.setProperty("DB_PASS", "");
    }

    @Test
    public void testNonEligibleByAge() {
        Donor donor = new Donor();
        donor.setFirstName("John");
        donor.setLastName("Doe");
        donor.setCin(UUID.randomUUID().toString().substring(0, 10)); // Unique CIN
        donor.setSex(Sex.MALE);
        donor.setDayOfBirth(LocalDate.now().minusYears(70)); // Too old
        donor.setBloodGroup(BloodGroup.A);
        donor.setRhesus(Rhesus.POSITIVE);
        donor.setWeight(70.0);

        donorService.addDonor(donor);
        assertEquals(DonorStatus.INELIGIBLE, donor.getStatus());
    }

    @Test
    public void testNonEligibleByWeight() {
        Donor donor = new Donor();
        donor.setFirstName("Jane");
        donor.setLastName("Doe");
        donor.setCin(UUID.randomUUID().toString().substring(0, 10)); // Unique CIN
        donor.setSex(Sex.FEMALE);
        donor.setDayOfBirth(LocalDate.now().minusYears(30));
        donor.setBloodGroup(BloodGroup.B);
        donor.setRhesus(Rhesus.NEGATIVE);
        donor.setWeight(40.0); // Too low

        donorService.addDonor(donor);
        assertEquals(DonorStatus.INELIGIBLE, donor.getStatus());
    }
}