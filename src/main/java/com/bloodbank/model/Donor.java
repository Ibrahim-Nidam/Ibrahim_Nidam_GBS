package com.bloodbank.model;

import java.util.ArrayList;
import java.util.List;
import com.bloodbank.model.enums.DonorStatus;
import com.bloodbank.model.enums.MedicalCondition;
import com.bloodbank.model.enums.BloodGroup;
import com.bloodbank.model.enums.Rhesus;
import jakarta.persistence.*;

@Entity
@Table(name = "donors")
public class Donor extends User {
    
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private BloodGroup bloodGroup;
    
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Rhesus rhesus;
    
    @Column(nullable = false)
    private Double weight;
    
    @Column(nullable = false)
    @Enumerated(EnumType.STRING)
    private DonorStatus status = DonorStatus.AVAILABLE;

    @ElementCollection(targetClass = MedicalCondition.class)
    @Enumerated(EnumType.STRING)
    @CollectionTable(name = "donor_conditions", joinColumns = @JoinColumn(name = "donor_id"))
    @Column(name = "condition")
    private List<MedicalCondition> medicalConditions = new ArrayList<>();
    
    @OneToMany(mappedBy = "donor", cascade = CascadeType.ALL)
    private List<Association> associations;
    
    public BloodGroup getBloodGroup() { return bloodGroup; }
    public Rhesus getRhesus() { return rhesus; }
    public Double getWeight() { return weight; }
    public DonorStatus getStatus() { return status; }
    public List<MedicalCondition> getMedicalConditions() { return medicalConditions; }
    public List<Association> getAssociations() { return associations; }
    
    public void setBloodGroup(BloodGroup bloodGroup) { this.bloodGroup = bloodGroup; }
    public void setRhesus(Rhesus rhesus) { this.rhesus = rhesus; }
    public void setWeight(Double weight) { this.weight = weight; }
    public void setStatus(DonorStatus status) { this.status = status; }
    public void setMedicalConditions(List<MedicalCondition> medicalConditions) { this.medicalConditions = medicalConditions; }
    public void setAssociations(List<Association> associations) { this.associations = associations; }
}