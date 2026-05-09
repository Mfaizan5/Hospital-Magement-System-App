-- views.sql
-- Useful views for simplified queries in the application

-- 1) vw_appointment_summary: joins Patient, Doctor, Department, Appointment into a flat view
CREATE OR REPLACE VIEW vw_appointment_summary AS
SELECT
  a.id AS appointment_id,
  a.appointment_date,
  a.status,
  CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
  p.id AS patient_id,
  CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
  d.id AS doctor_id,
  dept.name AS department_name,
  a.reason,
  a.notes
FROM Appointment a
JOIN Patient p ON a.patient_id = p.id
JOIN Doctor d ON a.doctor_id = d.id
JOIN Department dept ON d.department_id = dept.id;

-- 2) vw_doctor_workload: shows each doctor with their total appointment count and department
CREATE OR REPLACE VIEW vw_doctor_workload AS
SELECT
  d.id AS doctor_id,
  CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
  d.specialization,
  dept.name AS department_name,
  COALESCE(appt_counts.appointment_count, 0) AS appointment_count
FROM Doctor d
LEFT JOIN (
  SELECT doctor_id, COUNT(*) AS appointment_count
  FROM Appointment
  GROUP BY doctor_id
) appt_counts ON appt_counts.doctor_id = d.id
JOIN Department dept ON d.department_id = dept.id;

-- 3) vw_patient_prescription_history: shows each patient with all medicines ever prescribed to them
CREATE OR REPLACE VIEW vw_patient_prescription_history AS
SELECT
  p.id AS patient_id,
  CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
  pr.id AS prescription_id,
  pr.issued_date,
  m.id AS medicine_id,
  m.name AS medicine_name,
  pm.dosage,
  pm.quantity,
  pm.instructions
FROM Patient p
JOIN Appointment a ON a.patient_id = p.id
JOIN Prescription pr ON pr.appointment_id = a.id
JOIN PrescriptionMedicine pm ON pm.prescription_id = pr.id
JOIN Medicine m ON m.id = pm.medicine_id;
