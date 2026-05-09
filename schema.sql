--
-- schema.sql
-- Hospital Management System DDL
--
-- Normalization notes (3NF):
-- 1NF: Each table has atomic columns (no repeating groups or arrays).
-- 2NF: Every non-key attribute depends on the whole primary key. For single-column primary keys this reduces to "every non-key depends on the primary key". Composite keys (where used) store only attributes about that composite relationship.
-- 3NF: No transitive dependencies. Attributes that depend on other non-key attributes were moved to their own tables (e.g., Department separate from Doctor). Join tables (Appointment, PrescriptionMedicine) contain only foreign keys and attributes specific to the relationship.
--
-- The table design enforces referential integrity via foreign keys and uses ON DELETE rules chosen to preserve business logic:
-- - Deleting a Department is restricted while Doctors exist (ON DELETE RESTRICT).
-- - Deleting a Doctor or Patient will cascade to Appointments where appropriate or be restricted to avoid accidental data loss where semantically required.
--

CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

-- Department: 1:M -> Doctor
CREATE TABLE IF NOT EXISTS Department (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    floor INT NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Doctor: belongs to Department
CREATE TABLE IF NOT EXISTS Doctor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    license_number VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    specialization VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    hire_date DATE NOT NULL,
    salary DECIMAL(10,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES Department(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Patient
CREATE TABLE IF NOT EXISTS Patient (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('Male','Female','Other') NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(150),
    address TEXT,
    emergency_contact VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (dob < CURRENT_DATE)
) ENGINE=InnoDB;

-- Appointment: links Patient <-> Doctor (M:N via appointments)
CREATE TABLE IF NOT EXISTS Appointment (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status ENUM('Scheduled','Completed','Cancelled') NOT NULL DEFAULT 'Scheduled',
    reason VARCHAR(255),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patient(id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES Doctor(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Prescription: per appointment (1:M from Appointment to Prescription)
CREATE TABLE IF NOT EXISTS Prescription (
    id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    issued_date DATE NOT NULL,
    instructions TEXT,
    prescribing_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (appointment_id) REFERENCES Appointment(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Medicine catalog
CREATE TABLE IF NOT EXISTS Medicine (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(8,2) NOT NULL DEFAULT 0.00,
    stock INT NOT NULL DEFAULT 0,
    manufacturer VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (name),
    CHECK (price >= 0),
    CHECK (stock >= 0)
) ENGINE=InnoDB;

-- PrescriptionMedicine: links Prescription <-> Medicine (M:N)
CREATE TABLE IF NOT EXISTS PrescriptionMedicine (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prescription_id INT NOT NULL,
    medicine_id INT NOT NULL,
    dosage VARCHAR(100) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    instructions TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (prescription_id) REFERENCES Prescription(id) ON DELETE CASCADE,
    FOREIGN KEY (medicine_id) REFERENCES Medicine(id) ON DELETE RESTRICT,
    UNIQUE (prescription_id, medicine_id),
    CHECK (quantity > 0)
) ENGINE=InnoDB;

-- Additional constraints and modifications via ALTER as requested
-- 1) Add last_updated column to Appointment
ALTER TABLE Appointment
    ADD COLUMN last_updated TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP;

-- 2) Add UNIQUE constraint on Doctor email (using ALTER as requested)
ALTER TABLE Doctor
    ADD CONSTRAINT uq_doctor_email UNIQUE (email);

-- 3) Modify the `status` column of Appointment using ALTER (e.g., add 'No-Show')
ALTER TABLE Appointment
    MODIFY COLUMN status ENUM('Scheduled','Completed','Cancelled','No-Show') NOT NULL DEFAULT 'Scheduled';

-- End of schema
COMMIT;
