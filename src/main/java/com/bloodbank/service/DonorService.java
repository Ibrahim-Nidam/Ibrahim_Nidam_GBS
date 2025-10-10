package com.bloodbank.service;

import java.time.LocalDate;
import java.time.Period;
import java.util.List;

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

    public List<Donor> getDonorsByStatus(DonorStatus status){
        List<Donor> allDonors = donorRepository.findAll();
        if(status == null){
            return allDonors;
        }
        return allDonors.stream()
                .filter(donor -> donor.getStatus() == status)
                .toList();
    }

    public void deleteDonor(Donor donor){
        donorRepository.delete(donor);
    }

    public void updateDonor(Donor donor) throws IllegalArgumentException {
        updateDonorStatus(donor);
        donorRepository.update(donor);
    }

    private void updateDonorStatus(Donor donor) {
        int age = Period.between(donor.getDayOfBirth(), LocalDate.now()).getYears();
        boolean eligible = true;

        if (age < 18 || age > 65) eligible = false;
        if (donor.getWeight() < 50) eligible = false;
        if (donor.getMedicalConditions() != null && !donor.getMedicalConditions().isEmpty()) eligible = false;

        donor.setStatus(eligible ? DonorStatus.AVAILABLE : DonorStatus.INELIGIBLE);
    }
}
