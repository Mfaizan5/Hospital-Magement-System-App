USE hospital_db;

-- Seed data for Hospital Management System

-- Departments (5)
INSERT INTO Department (id, name, floor, phone) VALUES
(1, 'Cardiology', 2, '021-111-1001'),
(2, 'Neurology', 3, '021-111-1002'),
(3, 'Pediatrics', 4, '021-111-1003'),
(4, 'Orthopedics', 5, '021-111-1004'),
(5, 'General Medicine', 1, '021-111-1005');

-- Doctors (10) - Pakistani / Muslim names
INSERT INTO Doctor (id, first_name, last_name, license_number, email, phone, specialization, department_id, hire_date, salary) VALUES
(1, 'Muhammad', 'Ahmed', 'LIC-PAK-1001', 'm.ahmed@example.com', '0300-1110001', 'Interventional Cardiology', 1, '2015-06-12', 150000.00),
(2, 'Ayesha', 'Khan', 'LIC-PAK-1002', 'ayesha.khan@example.com', '0300-1110002', 'Clinical Neurology', 2, '2018-03-20', 120000.00),
(3, 'Ali', 'Raza', 'LIC-PAK-1003', 'ali.raza@example.com', '0300-1110003', 'Pediatrician', 3, '2017-11-05', 90000.00),
(4, 'Fatima', 'Siddiqui', 'LIC-PAK-1004', 'fatima.siddiqui@example.com', '0300-1110004', 'Orthopedic Surgery', 4, '2016-09-15', 130000.00),
(5, 'Omar', 'Farooq', 'LIC-PAK-1005', 'omar.farooq@example.com', '0300-1110005', 'General Medicine', 5, '2019-01-10', 95000.00),
(6, 'Sara', 'Malik', 'LIC-PAK-1006', 'sara.malik@example.com', '0300-1110006', 'Cardiology', 1, '2020-07-01', 110000.00),
(7, 'Hassan', 'Ali', 'LIC-PAK-1007', 'hassan.ali@example.com', '0300-1110007', 'Neurology', 2, '2014-02-18', 140000.00),
(8, 'Zainab', 'Noor', 'LIC-PAK-1008', 'zainab.noor@example.com', '0300-1110008', 'Pediatrics', 3, '2021-05-22', 88000.00),
(9, 'Bilal', 'Shah', 'LIC-PAK-1009', 'bilal.shah@example.com', '0300-1110009', 'Orthopedics', 4, '2013-12-02', 135000.00),
(10, 'Noorullah', 'Khan', 'LIC-PAK-1010', 'noor.khan@example.com', '0300-1110010', 'Internal Medicine', 5, '2012-08-30', 160000.00);

-- Patients (20) - Pakistani / Muslim names
INSERT INTO Patient (id, first_name, last_name, dob, gender, phone, email, address, emergency_contact) VALUES
(1, 'Ahmed', 'Hussain', '1985-02-14', 'Male', '0321-5551001', 'ahmed.hussain@example.com', 'Karachi, Sindh', 'Fatima Hussain - 0321-5551002'),
(2, 'Amina', 'Qureshi', '1992-07-30', 'Female', '0321-5551003', 'amina.qureshi@example.com', 'Lahore, Punjab', 'Ali Qureshi - 0321-5551004'),
(3, 'Sajid', 'Khan', '1978-11-05', 'Male', '0321-5551005', 'sajid.khan@example.com', 'Islamabad', 'Salma Khan - 0321-5551006'),
(4, 'Maryam', 'Farooq', '2001-04-18', 'Female', '0321-5551007', 'maryam.farooq@example.com', 'Rawalpindi', 'Omar Farooq - 0321-5551008'),
(5, 'Yasir', 'Mir', '1969-09-22', 'Male', '0321-5551009', 'yasir.mir@example.com', 'Peshawar', 'Naila Mir - 0321-5551010'),
(6, 'Zoya', 'Saeed', '1989-12-01', 'Female', '0321-5551011', 'zoya.saeed@example.com', 'Multan', 'Saeed Ahmed - 0321-5551012'),
(7, 'Imran', 'Aziz', '1995-03-03', 'Male', '0321-5551013', 'imran.aziz@example.com', 'Faisalabad', 'Hina Aziz - 0321-5551014'),
(8, 'Sana', 'Nawaz', '2010-06-10', 'Female', '0321-5551015', 'sana.nawaz@example.com', 'Sukkur', 'Nawaz Ahmed - 0321-5551016'),
(9, 'Adnan', 'Rashid', '1982-08-27', 'Male', '0321-5551017', 'adnan.rashid@example.com', 'Quetta', 'Ayesha Rashid - 0321-5551018'),
(10, 'Hira', 'Khalid', '1998-10-12', 'Female', '0321-5551019', 'hira.khalid@example.com', 'Gujranwala', 'Khalid Iqbal - 0321-5551020'),
(11, 'Farhan', 'Iqbal', '1972-01-17', 'Male', '0321-5551021', 'farhan.iqbal@example.com', 'Hyderabad', 'Sadia Iqbal - 0321-5551022'),
(12, 'Nadia', 'Baloch', '1987-05-05', 'Female', '0321-5551023', 'nadia.baloch@example.com', 'Larkana', 'Ghulam Baloch - 0321-5551024'),
(13, 'Usman', 'Shaikh', '2005-09-09', 'Male', '0321-5551025', 'usman.shaikh@example.com', 'Sialkot', 'Rukhsana Shaikh - 0321-5551026'),
(14, 'Areeba', 'Javed', '1990-11-11', 'Female', '0321-5551027', 'areeba.javed@example.com', 'Bahawalpur', 'Javed Iqbal - 0321-5551028'),
(15, 'Raza', 'Zaidi', '1958-06-06', 'Male', '0321-5551029', 'raza.zaidi@example.com', 'Sargodha', 'Naveed Zaidi - 0321-5551030'),
(16, 'Sadia', 'Khan', '1999-02-02', 'Female', '0321-5551031', 'sadia.khan@example.com', 'Okara', 'Talha Khan - 0321-5551032'),
(17, 'Bilal', 'Ahmed', '2012-12-12', 'Male', '0321-5551033', 'bilal.ahmed@example.com', 'Attock', 'Rafia Ahmed - 0321-5551034'),
(18, 'Noman', 'Rafiq', '1984-03-23', 'Male', '0321-5551035', 'noman.rafiq@example.com', 'Kohat', 'Mehwish Rafiq - 0321-5551036'),
(19, 'Huma', 'Niaz', '1976-07-07', 'Female', '0321-5551037', 'huma.niaz@example.com', 'Dera Ismail Khan', 'Niaz Ahmed - 0321-5551038'),
(20, 'Tariq', 'Butt', '1965-05-25', 'Male', '0321-5551039', 'tariq.butt@example.com', 'Mardan', 'Shazia Butt - 0321-5551040');

-- Medicines (10)
INSERT INTO Medicine (id, name, description, price, stock, manufacturer) VALUES
(1, 'Paracetamol', 'Pain reliever and fever reducer', 5.00, 500, 'PakPharma Ltd'),
(2, 'Amoxicillin', 'Broad-spectrum antibiotic', 12.50, 200, 'Medicorp'),
(3, 'Ibuprofen', 'Anti-inflammatory analgesic', 8.00, 300, 'HealthPlus'),
(4, 'Azithromycin', 'Macrolide antibiotic', 20.00, 150, 'GlobalMed'),
(5, 'Metformin', 'Type 2 diabetes oral medication', 15.00, 250, 'GlucoCare'),
(6, 'Atorvastatin', 'Cholesterol-lowering statin', 25.00, 120, 'CardioLabs'),
(7, 'Omeprazole', 'Proton pump inhibitor for acid reflux', 10.00, 220, 'DigestiveHealth'),
(8, 'Cetirizine', 'Antihistamine for allergies', 6.00, 400, 'AllerFree'),
(9, 'Salbutamol', 'Bronchodilator (inhaler/tablet)', 18.00, 90, 'Respira'),
(10, 'Insulin (Humulin)', 'Short-acting insulin', 50.00, 60, 'BioInsulin');

-- Appointments (30) - referencing patients and doctors
INSERT INTO Appointment (id, patient_id, doctor_id, appointment_date, status, reason, notes, created_at) VALUES
(1, 1, 1, '2026-04-01 09:00:00', 'Completed', 'Chest pain', 'ECG done, referred for stress test', '2026-03-25 10:00:00'),
(2, 2, 3, '2026-04-02 10:30:00', 'Completed', 'Child fever', 'Prescribed antipyretic', '2026-03-26 11:00:00'),
(3, 3, 7, '2026-03-30 14:00:00', 'Completed', 'Headache and dizziness', 'MRI recommended', '2026-03-20 09:00:00'),
(4, 4, 5, '2026-04-05 11:00:00', 'Scheduled', 'General checkup', '', '2026-03-28 12:00:00'),
(5, 5, 9, '2026-03-15 08:30:00', 'Completed', 'Knee pain', 'X-ray showed mild OA', '2026-03-10 08:00:00'),
(6, 6, 2, '2026-04-10 13:00:00', 'Scheduled', 'Neurological consult', '', '2026-04-01 09:00:00'),
(7, 7, 4, '2026-02-20 15:00:00', 'Completed', 'Fracture follow-up', 'Cast removed', '2026-02-10 07:00:00'),
(8, 8, 3, '2026-01-10 09:30:00', 'Completed', 'Pediatric vaccination', 'All vaccines up-to-date', '2026-01-01 10:00:00'),
(9, 9, 10, '2026-03-22 16:00:00', 'Completed', 'Diabetes follow-up', 'Adjusted insulin dose', '2026-03-18 11:00:00'),
(10, 10, 6, '2026-04-12 10:00:00', 'Scheduled', 'Cardiology review', '', '2026-04-02 10:30:00'),
(11, 11, 1, '2026-03-05 09:00:00', 'Completed', 'Shortness of breath', 'Echocardiogram booked', '2026-02-28 09:00:00'),
(12, 12, 8, '2026-02-14 11:00:00', 'Completed', 'Child cough', 'Prescribed syrup', '2026-02-10 08:00:00'),
(13, 13, 3, '2026-03-28 12:00:00', 'Completed', 'Adolescent check', 'Healthy', '2026-03-20 13:00:00'),
(14, 14, 5, '2026-04-15 14:30:00', 'Scheduled', 'Fever and fatigue', '', '2026-04-05 12:00:00'),
(15, 15, 9, '2026-02-01 10:00:00', 'Completed', 'Back pain', 'Physiotherapy referred', '2026-01-25 09:00:00'),
(16, 16, 2, '2026-03-10 09:30:00', 'Completed', 'Migraine', 'Medication adjusted', '2026-03-05 07:00:00'),
(17, 17, 3, '2026-04-02 08:30:00', 'Completed', 'Child checkup', 'Growth normal', '2026-03-30 08:00:00'),
(18, 18, 7, '2026-03-12 15:30:00', 'Cancelled', 'Neurology consult', 'Patient cancelled', '2026-03-01 10:00:00'),
(19, 19, 10, '2026-03-25 09:00:00', 'Completed', 'Hypertension', 'Medication reviewed', '2026-03-20 10:00:00'),
(20, 20, 5, '2026-04-20 11:30:00', 'Scheduled', 'General symptoms', '', '2026-04-10 11:00:00'),
(21, 1, 6, '2026-02-18 10:00:00', 'Completed', 'Follow-up', 'Stable', '2026-02-10 09:00:00'),
(22, 2, 4, '2026-01-22 13:00:00', 'Completed', 'Fracture assessment', 'Surgery not required', '2026-01-15 08:00:00'),
(23, 3, 1, '2026-03-02 14:00:00', 'Completed', 'Chest discomfort', 'Observation', '2026-02-25 12:00:00'),
(24, 4, 9, '2026-02-05 09:30:00', 'Completed', 'Knee review', 'Improved', '2026-01-28 09:00:00'),
(25, 5, 10, '2026-03-18 10:30:00', 'Completed', 'Diabetes education', 'Diet plan provided', '2026-03-10 10:00:00'),
(26, 6, 8, '2026-04-08 12:00:00', 'Scheduled', 'Vaccination', '', '2026-04-01 08:00:00'),
(27, 7, 2, '2026-03-08 11:00:00', 'Completed', 'Seizure review', 'Medication stable', '2026-03-01 09:00:00'),
(28, 8, 3, '2026-02-25 15:00:00', 'Completed', 'Routine check', 'All good', '2026-02-20 10:00:00'),
(29, 9, 1, '2026-04-03 09:15:00', 'Scheduled', 'Cardiac rehabilitation', '', '2026-03-29 11:00:00'),
(30, 10, 4, '2026-03-14 14:45:00', 'Completed', 'Post-op review', 'Healing well', '2026-03-05 12:00:00');

-- Prescriptions (15) - link to appointments
INSERT INTO Prescription (id, appointment_id, issued_date, instructions, prescribing_notes) VALUES
(1, 1, '2026-04-01', 'Take one tablet every 8 hours', 'Prescribed for chest pain relief'),
(2, 2, '2026-04-02', 'Paracetamol syrup as needed', 'For fever control in child'),
(3, 3, '2026-03-30', 'One tablet daily', 'Short course of antibiotics'),
(4, 5, '2026-03-15', 'NSAID as needed', 'For knee pain'),
(5, 8, '2026-01-10', 'Vaccination schedule updated', 'No medicines'),
(6, 9, '2026-03-22', 'Insulin dose adjusted', 'Monitor blood sugar daily'),
(7, 11, '2026-03-05', 'Beta-blocker added', 'Start low dose'),
(8, 12, '2026-02-14', 'Cough syrup 5ml twice daily', 'Symptomatic treatment'),
(9, 13, '2026-03-28', 'Multivitamin daily', 'Support growth'),
(10, 15, '2026-02-01', 'Physical therapy exercises', 'Refer to physiotherapy'),
(11, 16, '2026-03-10', 'Triptan PRN', 'For migraine attacks'),
(12, 17, '2026-04-02', 'Vitamin D supplement', 'Growth support'),
(13, 19, '2026-03-25', 'ACE inhibitor started', 'For hypertension'),
(14, 21, '2026-02-18', 'Continue current meds', 'Stable follow-up'),
(15, 23, '2026-03-02', 'Statin prescribed', 'Cholesterol management');

-- PrescriptionMedicine (20) - mapping prescriptions to medicines
INSERT INTO PrescriptionMedicine (id, prescription_id, medicine_id, dosage, quantity, instructions) VALUES
(1, 1, 6, '10 mg', 30, 'Once daily'),
(2, 2, 1, '120 mg/5ml', 2, 'Syrup for child, as directed'),
(3, 3, 2, '500 mg', 14, 'Twice daily'),
(4, 4, 3, '200 mg', 10, 'After meals'),
(5, 6, 10, '10 units', 60, 'Subcutaneous as directed'),
(6, 7, 6, '5 mg', 30, 'Once daily'),
(7, 8, 1, '5 ml', 1, 'As needed for cough'),
(8, 9, 1, '500 mg', 30, 'One daily'),
(9, 10, 3, '400 mg', 20, 'For pain management'),
(10, 11, 3, '200 mg', 15, 'For migraine pain'),
(11, 12, 8, '5 mg', 30, 'Allergy support'),
(12, 13, 6, '20 mg', 30, 'Cholesterol control'),
(13, 14, 1, '500 mg', 20, 'Maintenance'),
(14, 15, 7, '20 mg', 30, 'For reflux'),
(15, 1, 7, '20 mg', 10, 'Antacid adjunct'),
(16, 4, 3, '200 mg', 5, 'Short course'),
(17, 5, 5, '500 mg', 60, 'Diabetes oral med'),
(18, 6, 10, '8 units', 30, 'Adjust per glucose'),
(19, 13, 2, '250 mg', 10, 'Antibiotic for infection'),
(20, 9, 8, '10 mg', 30, 'Seasonal allergy');

COMMIT;
