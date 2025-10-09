package com.bloodbank.model;

import java.time.LocalDate;
import java.util.UUID;

import com.bloodbank.model.enums.Sex;

import jakarta.persistence.*;

@MappedSuperclass
public abstract class User {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(columnDefinition = "UUID", updatable = false, nullable = false)
    private UUID id;

    @Column(nullable = false)
    private String firstName;

    @Column(nullable = false)
    private String lastName;

    @Column(unique = true, nullable = false)
    private String cin;

    @Column(nullable = true)
    private String phoneNumber;

    @Column(name = "dayOfBirth", nullable = false)
    private LocalDate dayOfBirth;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Sex sex;

    public UUID getId(){ return id; }
    public String getFirstName(){ return firstName; }
    public String getLastName(){ return lastName; }
    public String getCin(){ return cin; }
    public String getPhoneNumber(){ return phoneNumber; }
    public LocalDate getDayOfBirth(){ return dayOfBirth; }
    public Sex getSex(){ return sex; }

    public void setId(UUID id){ this.id = id; }
    public void setFirstName(String firstName){ this.firstName = firstName; }
    public void setLastName(String lastName){ this.lastName = lastName; }
    public void setCin(String cin){ this.cin = cin; }
    public void SetPhoneNumber(String phoneNumber){ this.phoneNumber = phoneNumber; }
    public void setDayOfBirth(LocalDate dayOfBirth){ this.dayOfBirth = dayOfBirth; }
    public void setSex(Sex sex){ this.sex = sex; }

}
