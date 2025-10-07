-- Active: 1738622539335@@127.0.0.1@5432@banque_sang_db
-- Table Users (classe mère)
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    lastName VARCHAR(50) NOT NULL,
    firstName VARCHAR(50) NOT NULL,
    cin VARCHAR(20) UNIQUE NOT NULL,
    phoneNumber VARCHAR(20),
    dayOfBirth DATE NOT NULL,
    sex VARCHAR(10) NOT NULL CHECK (sex IN ('HOMME', 'FEMME')),
    blood_group VARCHAR(3) NOT NULL CHECK (blood_group IN ('A','B','AB','O')),
    rhesus VARCHAR(2) NOT NULL CHECK (rhesus IN ('+','-')),
    user_type VARCHAR(20) NOT NULL CHECK (user_type IN ('DONOR', 'RECEIVER')),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP
);

-- Indices pour accélérer les recherches fréquentes
CREATE INDEX idx_users_bloodgroup ON users(blood_group);
CREATE INDEX idx_users_rhesus ON users(rhesus);
CREATE INDEX idx_users_user_type ON users(user_type);


-- Table Donors
CREATE TABLE donors (
    user_id INT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    weight DECIMAL(4,1) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'DISPONIBLE' CHECK (status IN ('DISPONIBLE','INDISPONIBLE')),
    has_disease BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP
);

CREATE INDEX idx_donors_status ON donors(status);


-- Table Receivers
CREATE TABLE receivers (
    user_id INT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    priority VARCHAR(20) NOT NULL CHECK (priority IN ('HIGH','MEDIUM','LOW')),
    state VARCHAR(20) NOT NULL DEFAULT 'EN_ATTENTE' CHECK (state IN ('EN_ATTENTE','RECU','ANNULE')),
    needed_bags INT NOT NULL CHECK (needed_bags > 0),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP
);

CREATE INDEX idx_receivers_priority ON receivers(priority);
CREATE INDEX idx_receivers_state ON receivers(state);


-- Table Donations (relation plusieurs donneurs → un receveur)
CREATE TABLE donations (
    donor_id INT NOT NULL REFERENCES donors(user_id) ON DELETE CASCADE,
    receiver_id INT NOT NULL REFERENCES receivers(user_id) ON DELETE CASCADE,
    donation_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY(donor_id, receiver_id)
);

CREATE INDEX idx_donations_donor ON donations(donor_id);
CREATE INDEX idx_donations_receiver ON donations(receiver_id);
