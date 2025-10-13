package com.bloodbank.model;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Date;
import java.util.UUID;
import jakarta.persistence.*;

@Entity
@Table(name = "associations")
public class Association {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(columnDefinition = "UUID", updatable = false, nullable = false)
    private UUID id;

    @ManyToOne
    @JoinColumn(name = "donor_id", nullable = false)
    private Donor donor;

    @ManyToOne
    @JoinColumn(name = "receiver_id", nullable = false)
    private Receiver receiver;

    @Column(name = "association_date", nullable = false)
    private LocalDateTime associationDate;

    @Column(name = "completed", nullable = false)
    private boolean completed = false;

    // Constructor
    public Association() {
        this.associationDate = LocalDateTime.now();
    }

    public Date getAssociationDateAsDate() {
        if (this.associationDate == null) {
            return null;
        }
        return Date.from(this.associationDate.atZone(ZoneId.systemDefault()).toInstant());
    }

    public UUID getId() { return id; }
    public Donor getDonor() { return donor; }
    public Receiver getReceiver() { return receiver; }
    public LocalDateTime getAssociationDate() { return associationDate; }
    public boolean isCompleted() { return completed; }

    public void setId(UUID id) { this.id = id; }
    public void setDonor(Donor donor) { this.donor = donor; }
    public void setReceiver(Receiver receiver) { this.receiver = receiver; }
    public void setAssociationDate(LocalDateTime associationDate) { this.associationDate = associationDate; }
    public void setCompleted(boolean completed) { this.completed = completed; }
}