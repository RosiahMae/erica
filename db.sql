-- 1. Create the database
CREATE DATABASE IF NOT EXISTS lacy_k_db;
USE lacy_k_db;

-- 2. Table to track emails assigned to buyers and their expiration timers
CREATE TABLE assigned_emails (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    buyer_name VARCHAR(255),
    access_expires_at DATETIME NOT NULL, -- This fuels the live timer!
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Table to store the fetched SHEIN emails and OTPs
CREATE TABLE fetched_emails (
    id INT AUTO_INCREMENT PRIMARY KEY,
    recipient_email VARCHAR(255) NOT NULL,
    sender_name VARCHAR(100),
    subject VARCHAR(255),
    snippet TEXT,
    otp_code VARCHAR(20) DEFAULT NULL, -- Extracted 4-6 digit code
    received_date DATETIME NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (recipient_email) REFERENCES assigned_emails(email_address) ON DELETE CASCADE
);
