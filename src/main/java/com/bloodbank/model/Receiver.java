package com.bloodbank.model;

import com.bloodbank.model.enums.BloodGroup;
import com.bloodbank.model.enums.ReceiverPriority;
import com.bloodbank.model.enums.ReceiverState;
import com.bloodbank.model.enums.Rhesus;
import jakarta.persistence.*;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "receivers")
public class Receiver extends User {

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private BloodGroup bloodGroup;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Rhesus rhesus;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, name = "bloodgroupneeded")
    private BloodGroup bloodGroupNeeded;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, name = "rhesusneeded")
    private Rhesus rhesusNeeded;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private ReceiverPriority priority;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private ReceiverState state = ReceiverState.WAITING;

    @Column(nullable = false, name = "registration_date")
    private LocalDate registrationDate;

    @OneToMany(mappedBy = "receiver", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Association> associations = new ArrayList<>();

    // Getters
    public BloodGroup getBloodGroup() { return bloodGroup; }
    public Rhesus getRhesus() { return rhesus; }
    public BloodGroup getBloodGroupNeeded() { return bloodGroupNeeded; }
    public Rhesus getRhesusNeeded() { return rhesusNeeded; }
    public ReceiverPriority getPriority() { return priority; }
    public ReceiverState getState() { return state; }
    public LocalDate getRegistrationDate() { return registrationDate; }
    public List<Association> getAssociations() { return associations; }

    // Setters
    public void setBloodGroup(BloodGroup bloodGroup) { this.bloodGroup = bloodGroup; }
    public void setRhesus(Rhesus rhesus) { this.rhesus = rhesus; }
    public void setBloodGroupNeeded(BloodGroup bloodGroupNeeded) { this.bloodGroupNeeded = bloodGroupNeeded; }
    public void setRhesusNeeded(Rhesus rhesusNeeded) { this.rhesusNeeded = rhesusNeeded; }
    public void setPriority(ReceiverPriority priority) { this.priority = priority; }
    public void setState(ReceiverState state) { this.state = state; }
    public void setRegistrationDate(LocalDate registrationDate) { this.registrationDate = registrationDate; }
    public void setAssociations(List<Association> associations) { this.associations = associations; }
}