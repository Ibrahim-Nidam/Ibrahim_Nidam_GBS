package com.bloodbank.service;

import com.bloodbank.model.Receiver;
import com.bloodbank.model.enums.ReceiverPriority;
import com.bloodbank.model.enums.ReceiverState;
import com.bloodbank.repository.ReceiverRepository;

import java.util.List;
import java.util.UUID;

public class ReceiverService {
    private final ReceiverRepository repository = new ReceiverRepository();

    public void createReceiver(Receiver receiver) {
        receiver.setState(ReceiverState.WAITING);
        repository.create(receiver);
    }

    public Receiver getReceiverById(UUID id) {
        return repository.findById(id);
    }

    public List<Receiver> getAllReceivers(ReceiverPriority priority) {
        return repository.findAll(priority);
    }

    public void updateReceiver(Receiver receiver) {
        //updateState(receiver);
        repository.update(receiver);
    }

    public void deleteReceiver(UUID id) {
        repository.delete(id);
    }

    public void updateState(Receiver receiver) {
        int requiredDonors = getRequiredDonors(receiver.getPriority());
        int currentDonors = receiver.getAssociations().size();
        if (currentDonors >= requiredDonors) {
            receiver.setState(ReceiverState.SATISFIED);
        } else {
            receiver.setState(ReceiverState.WAITING);
        }
    }

    private int getRequiredDonors(ReceiverPriority priority) {
        return switch (priority) {
            case CRITICAL -> 4;
            case URGENT -> 3;
            case NORMAL -> 1;
        };
    }
}