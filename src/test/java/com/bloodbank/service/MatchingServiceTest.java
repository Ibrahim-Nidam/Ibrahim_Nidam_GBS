package com.bloodbank.service;

import com.bloodbank.model.Donor;
import com.bloodbank.model.Receiver;
import com.bloodbank.model.enums.BloodGroup;
import com.bloodbank.model.enums.Rhesus;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class MatchingServiceTest {

    private MatchingService matchingService;
    private Donor donor;
    private Receiver receiver;

    @BeforeEach
    void setUp() {
        matchingService = new MatchingService();
        donor = new Donor();
        receiver = new Receiver();
    }

    @Test
    void testCompatibility_ABO_and_Rh() {
        // Test all combinations of ABO and Rh
        BloodGroup[] bloodGroups = {BloodGroup.A, BloodGroup.B, BloodGroup.AB, BloodGroup.O};
        Rhesus[] rhesusTypes = {Rhesus.POSITIVE, Rhesus.NEGATIVE};

        for (BloodGroup donorGroup : bloodGroups) {
            for (Rhesus donorRh : rhesusTypes) {
                donor.setBloodGroup(donorGroup);
                donor.setRhesus(donorRh);

                for (BloodGroup receiverGroup : bloodGroups) {
                    for (Rhesus receiverRh : rhesusTypes) {
                        receiver.setBloodGroupNeeded(receiverGroup);
                        receiver.setRhesusNeeded(receiverRh);

                        boolean expected = isExpectedCompatible(donorGroup, donorRh, receiverGroup, receiverRh);
                        boolean actual = matchingService.isCompatible(donor, receiver);

                        String message = String.format("Donor: %s%s, Receiver: %s%s, Expected: %b, Actual: %b",
                                donorGroup, donorRh == Rhesus.POSITIVE ? "+" : "-",
                                receiverGroup, receiverRh == Rhesus.POSITIVE ? "+" : "-",
                                expected, actual);
                        assertTrue(expected == actual, message);
                    }
                }
            }
        }
    }

    @Test
    void testNullInputs() {
        // Test null donor or receiver
        assertFalse(matchingService.isCompatible(null, receiver), "Should return false for null donor");
        assertFalse(matchingService.isCompatible(donor, null), "Should return false for null receiver");
        assertFalse(matchingService.isCompatible(null, null), "Should return false for both null");
    }

    private boolean isExpectedCompatible(BloodGroup donorGroup, Rhesus donorRh,
                                         BloodGroup receiverGroup, Rhesus receiverRh) {
        // Check Rhesus compatibility
        if (donorRh == Rhesus.POSITIVE && receiverRh == Rhesus.NEGATIVE) {
            return false;
        }

        // Check ABO compatibility
        return switch (donorGroup) {
            case A -> receiverGroup == BloodGroup.A || receiverGroup == BloodGroup.AB;
            case B -> receiverGroup == BloodGroup.B || receiverGroup == BloodGroup.AB;
            case AB -> receiverGroup == BloodGroup.AB;
            case O -> true; // O is universal donor
        };
    }
}