package com.bloodbank.service;

import java.time.LocalDate;
import java.time.Period;

import com.bloodbank.model.Donor;
import com.bloodbank.model.enums.DonorStatus;
import com.bloodbank.repository.DonorRepository;

public class DonorService {
    private final DonorRepository donorRepository = new DonorRepository();


    public void addDonor(Donor donor) throws IllegalArgumentException {

        int age = Period.between(donor.getDayOfBirth(), LocalDate.now()).getYears();
        boolean eligible = true;

        if(age < 18 || age > 65) eligible = false;
        if(donor.getWeight() < 50) eligible = false;
        if(donor.getMedicalConditions() != null && !donor.getMedicalConditions().isEmpty()) eligible = false;

        if(!eligible){
            donor.setStatus(DonorStatus.INELIGIBLE);
        } else {
            donor.setStatus(DonorStatus.AVAILABLE);
        }

        donorRepository.save(donor);
    }
}
