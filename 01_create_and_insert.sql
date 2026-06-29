-- ================================================
-- HOSPITAL OPERATIONS & REVENUE ANALYSIS
-- Created by: Sandra Igboanugo
-- Database: HospitalOperations
-- Description: Patient and visit data analysis
-- ================================================

-- ------------------------------------------------
-- STEP 1: Create the patients table
-- Stores demographic information for each patient
-- ------------------------------------------------
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(30),
    province VARCHAR(30),
    blood_group VARCHAR(5)
);

-- ------------------------------------------------
-- STEP 2: Create the visits table
-- Stores visit-level data linked to each patient
-- Foreign key ensures referential integrity
-- ------------------------------------------------
CREATE TABLE visits (
    visit_id INT PRIMARY KEY,
    patient_id INT,
    visit_date DATE,
    department VARCHAR(40),
    doctor_name VARCHAR(50),
    treatment_cost DECIMAL(8,2),
    payment_mode VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

-- ------------------------------------------------
-- Insert records into the patients table
-- 15 patients with Canadian names and cities
-- ------------------------------------------------
INSERT INTO patients VALUES
(1, 'James Tremblay', 'Male', 34, 'Calgary', 'Alberta', 'B+'),
(2, 'Sophie Bouchard', 'Female', 28, 'Montreal', 'Quebec', 'O+'),
(3, 'Liam MacDonald', 'Male', 45, 'Halifax', 'Nova Scotia', 'A+'),
(4, 'Emma Leblanc', 'Female', 32, 'Edmonton', 'Alberta', 'AB+'),
(5, 'Noah Gagnon', 'Male', 50, 'Quebec City', 'Quebec', 'O-'),
(6, 'Olivia Fortin', 'Female', 26, 'Winnipeg', 'Manitoba', 'B+'),
(7, 'Ethan Bergeron', 'Male', 39, 'Vancouver', 'British Columbia', 'A-'),
(8, 'Ava Pelletier', 'Female', 41, 'Ottawa', 'Ontario', 'O+'),
(9, 'William Roy', 'Male', 36, 'Saskatoon', 'Saskatchewan', 'B-'),
(10, 'Isabella Gauthier', 'Female', 30, 'Victoria', 'British Columbia', 'AB-'),
(11, 'Benjamin Cote', 'Female', 29, 'Toronto', 'Ontario', 'A+'),
(12, 'Charlotte Morin', 'Male', 52, 'Regina', 'Saskatchewan', 'B+'),
(13, 'Lucas Lavoie', 'Female', 24, 'Kelowna', 'British Columbia', 'O-'),
(14, 'Amelia Ouellet', 'Male', 48, 'Thunder Bay', 'Ontario', 'AB+'),
(15, 'Mason Girard', 'Female', 37, 'Montreal', 'Quebec', 'A-');

-- ------------------------------------------------
-- Insert records into the visits table
-- Includes one visit referencing a non-existent
-- patient (patient_id 16) to test data quality
-- ------------------------------------------------
INSERT INTO visits VALUES
(101, 1, '2025-01-01', 'Cardiology', 'Dr. Patel', 5000.00, 'Card'),
(102, 2, '2025-01-02', 'Dermatology', 'Dr. Nguyen', 1500.00, 'Cash'),
(103, 1, '2025-01-05', 'Orthopedic', 'Dr. Smith', 3000.00, 'Debit'),
(104, 3, '2025-01-06', 'Neurology', 'Dr. Khan', 7000.00, 'Card'),
(105, 4, '2025-01-06', 'Gynecology', 'Dr. Tremblay', 2500.00, 'Debit'),
(106, 5, '2025-01-07', 'General', 'Dr. Lee', 1200.00, 'Cash'),
(107, 6, '2025-01-08', 'ENT', 'Dr. Singh', 1800.00, 'Debit'),
(108, 7, '2025-01-09', 'Orthopedic', 'Dr. Smith', 3500.00, 'Card'),
(109, 8, '2025-01-09', 'Cardiology', 'Dr. Patel', 6200.00, 'Card'),
(110, 2, '2025-01-10', 'General', 'Dr. Lee', 1000.00, 'Cash'),
(111, 9, '2025-01-10', 'Dermatology', 'Dr. Nguyen', 1600.00, 'Debit'),
(112, 10, '2025-01-11', 'ENT', 'Dr. Singh', 2000.00, 'Card'),
(113, 3, '2025-01-11', 'Cardiology', 'Dr. Patel', 5500.00, 'Debit'),
(114, 5, '2025-01-12', 'Neurology', 'Dr. Khan', 7200.00, 'Card'),
(115, 8, '2025-01-12', 'General', 'Dr. Lee', 1300.00, 'Cash'),
(116, 4, '2025-01-13', 'General', 'Dr. Lee', 1100.00, 'Cash'),
(117, 6, '2025-01-13', 'Cardiology', 'Dr. Patel', 4800.00, 'Card'),
(118, 7, '2025-01-14', 'Dermatology', 'Dr. Nguyen', 1700.00, 'Debit'),
(119, 9, '2025-01-14', 'Orthopedic', 'Dr. Smith', 3100.00, 'Card'),
(120, 13, '2025-01-14', 'Gynecology', 'Dr. Tremblay', 3500.00, 'Card'),
(121, 16, '2025-01-15', 'General', 'Dr. Lee', 900.00, 'Cash');

