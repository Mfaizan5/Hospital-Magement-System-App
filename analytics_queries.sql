-- analytics_queries.sql
-- Advanced SQL queries for Hospital Management System

-- 1) Multi-Table Join (4 tables)
-- List all appointments with patient name, doctor name, department name, and appointment date
SELECT
  a.id AS appointment_id,
  CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
  CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
  dept.name AS department_name,
  a.appointment_date
FROM Appointment a
JOIN Patient p ON a.patient_id = p.id
JOIN Doctor d ON a.doctor_id = d.id
JOIN Department dept ON d.department_id = dept.id
ORDER BY a.appointment_date DESC;

-- 2) Aggregation with GROUP BY + HAVING
-- Find departments with more than 2 doctors, showing doctor count
SELECT
  dept.id,
  dept.name AS department_name,
  COUNT(doc.id) AS doctor_count
FROM Department dept
JOIN Doctor doc ON doc.department_id = dept.id
GROUP BY dept.id, dept.name
HAVING COUNT(doc.id) > 2;

-- 3) Aggregation
-- Total prescriptions per doctor, ordered by count descending
SELECT
  CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
  COUNT(pres.id) AS total_prescriptions
FROM Prescription pres
JOIN Appointment a ON pres.appointment_id = a.id
JOIN Doctor d ON a.doctor_id = d.id
GROUP BY d.id
ORDER BY total_prescriptions DESC;

-- 4) Subquery in WHERE
-- Find patients whose number of appointments is above the average
SELECT
  p.id,
  CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
  appt_counts.num_appointments
FROM Patient p
JOIN (
  SELECT patient_id, COUNT(*) AS num_appointments
  FROM Appointment
  GROUP BY patient_id
) appt_counts ON appt_counts.patient_id = p.id
WHERE appt_counts.num_appointments > (
  SELECT AVG(num_appointments) FROM (
    SELECT COUNT(*) AS num_appointments FROM Appointment GROUP BY patient_id
  ) AS sub_avg
);

-- 5) Subquery in FROM
-- Use a derived table to show the top 3 busiest doctors by appointment count
SELECT
  d.id AS doctor_id,
  CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
  dt.appointment_count
FROM (
  SELECT doctor_id, COUNT(*) AS appointment_count
  FROM Appointment
  GROUP BY doctor_id
) AS dt
JOIN Doctor d ON d.id = dt.doctor_id
ORDER BY dt.appointment_count DESC
LIMIT 3;

-- 6) LIKE with wildcard
-- Search patients whose first name starts with 'A'
SELECT id, first_name, last_name, phone, email
FROM Patient
WHERE first_name LIKE 'A%'
ORDER BY first_name;

-- 7) BETWEEN
-- Find appointments scheduled within a date range (March 1, 2026 to March 31, 2026)
SELECT id, patient_id, doctor_id, appointment_date, status
FROM Appointment
WHERE appointment_date BETWEEN '2026-03-01' AND '2026-03-31 23:59:59'
ORDER BY appointment_date;

-- 8) DISTINCT + ORDER BY
-- List unique medicine names used in prescriptions, alphabetically
SELECT DISTINCT m.name
FROM PrescriptionMedicine pm
JOIN Medicine m ON pm.medicine_id = m.id
ORDER BY m.name ASC;

-- 9) AVG + GROUP BY
-- Average age of patients per department they have been treated in
SELECT
  dept.id AS department_id,
  dept.name AS department_name,
  AVG(TIMESTAMPDIFF(YEAR, p.dob, CURDATE())) AS avg_age
FROM Appointment a
JOIN Patient p ON a.patient_id = p.id
JOIN Doctor d ON a.doctor_id = d.id
JOIN Department dept ON d.department_id = dept.id
GROUP BY dept.id, dept.name
ORDER BY avg_age DESC;

-- 10) COUNT + HAVING
-- Medicines prescribed more than 3 times across all prescriptions
SELECT
  m.id,
  m.name,
  COUNT(pm.id) AS times_prescribed
FROM PrescriptionMedicine pm
JOIN Medicine m ON pm.medicine_id = m.id
GROUP BY m.id, m.name
HAVING COUNT(pm.id) > 3
ORDER BY times_prescribed DESC;
