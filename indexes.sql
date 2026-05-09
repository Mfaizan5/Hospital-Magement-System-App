-- indexes.sql
-- Index creation with justification comments

-- Index on Patient last name for fast name searches
-- Optimizes queries that filter or sort by `last_name`, e.g., search and alphabetical lists
CREATE INDEX IF NOT EXISTS idx_patient_lastname ON Patient(last_name);

-- Index on Appointment date for date-range queries
-- Speeds up queries filtering by `appointment_date` (BETWEEN / ORDER BY date)
CREATE INDEX IF NOT EXISTS idx_appointment_date ON Appointment(appointment_date);

-- Index on Doctor department_id for JOIN performance
-- Optimizes joins between Doctor and Department and filters by department
CREATE INDEX IF NOT EXISTS idx_doctor_dept ON Doctor(department_id);

-- Composite index on PrescriptionMedicine for M:N lookups
-- Speeds up lookups by prescription and medicine (common join and existence checks)
CREATE INDEX IF NOT EXISTS idx_presc_med ON PrescriptionMedicine(prescription_id, medicine_id);

-- Notes:
-- These indexes are non-unique and chosen to help common read queries used in the app (search, filters, joins).
-- Avoid over-indexing; monitor write performance and adjust indexes as data grows.
