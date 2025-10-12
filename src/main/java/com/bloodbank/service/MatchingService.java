package com.bloodbank.service;

import com.bloodbank.model.Donor;
import com.bloodbank.model.Receiver;

public class MatchingService {

    public boolean isCompatible(Donor donor, Receiver receiver) {
        if (donor == null || receiver == null) {
            return false;
        }

        String donorBloodGroup = donor.getBloodGroup().name();
        String donorRhesus = donor.getRhesus().name();

        String receiverBloodGroupNeeded = receiver.getBloodGroupNeeded().name();
        String receiverRhesusNeeded = receiver.getRhesusNeeded().name();

        // Check Rhesus compatibility first (Rh- can donate to Rh- and Rh+, Rh+ only to Rh+)
        if (donorRhesus.equals("POSITIVE") && receiverRhesusNeeded.equals("NEGATIVE")) {
            return false;
        }


        return switch (donorBloodGroup) {
            case "A" -> receiverBloodGroupNeeded.equals("A") || receiverBloodGroupNeeded.equals("AB");
            case "B" -> receiverBloodGroupNeeded.equals("B") || receiverBloodGroupNeeded.equals("AB");
            case "AB" -> receiverBloodGroupNeeded.equals("AB");
            case "O" -> true;
            default -> false;
        };
    }
}