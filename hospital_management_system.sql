show databases;
create database HospitalManagementSystem;
use  HospitalManagementSystem;

CREATE TABLE Patients0 (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender ENUM('Male', 'Female', 'Other'),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(255),
    registration_date DATE
);

INSERT INTO Patients0 (patient_id, name, dob, gender, phone_number, email, address, registration_date) VALUES
(1, 'Vaidehi Berani', '2006-04-29', 'Female', '9876543210', 'vb@example.com', '12 MG Road, Ahmedabad', '2026-01-15'),
(2, 'Isha Sheth', '2005-05-13', 'Female', '9825012345', 'ishh@example.com', '45 CG Road, Ahmedabad', '2026-02-10'),
(3, 'Mansi Panchal', '2004-05-25', 'Female', '9898765432', 'mansu@example.com', '78 Satellite Road, Ahmedabad', '2026-03-05'),
(4, 'Harsh Sharma', '2004-02-21', 'Male', '9724098765', 'hshrma@example.com', '23 SG Highway, Ahmedabad', '2026-04-20'),
(5, 'Lalit Makwana', '2005-03-22', 'Male', '9909911223', 'lmakwana@example.com', '56 Navrangpura, Ahmedabad', '2026-05-12'),
(6, 'Krina Gajera', '2005-08-10', 'Female', '9601234567', 'kri@example.com', '89 Vastrapur, Ahmedabad', '2026-06-18');

select * from Patients0;

/*=====================================================================================*/

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    available_days VARCHAR(100),
    consultation_fee DECIMAL(10, 2)
);

INSERT INTO Doctors (doctor_id, name, specialization, phone_number, email, available_days, consultation_fee) VALUES
(1, 'Dr. Raj', 'Cardiology', '9825111222', 'raj@hospital.com', 'Mon, Wed, Fri', 800.00),
(2, 'Dr. Meera ', 'Dermatology', '9825222333', 'meera@hospital.com', 'Tue, Thu, Sat', 600.00),
(3, 'Dr. isha', 'Orthopedics', '9825333444', 'ishh@hospital.com', 'Mon, Tue, Thu', 750.00),
(4, 'Dr. vishwa', 'Pediatrics', '9825444555', 'viv@hospital.com', 'Wed, Fri, Sat', 500.00),
(5, 'Dr. mrunali', 'Neurology', '9825555666', 'mru@hospital.com', 'Mon, Thu, Fri', 1000.00),
(6, 'Dr. brijesh', 'General Medicine', '9825666777', 'brij@hospital.com', 'Mon to Sat', 400.00);

select * from Doctors;

/*===============================================================================================================*/

CREATE TABLE Appointments0 (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients0(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Appointments0 (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, 1, '2026-12-01', 'Completed'),
(2, 2, 2, '2026-12-02', 'Completed'),
(3, 3, 3, '2026-12-03', 'Cancelled'),
(4, 4, 4, '2026-12-05', 'Scheduled'),
(5, 5, 5, '2026-12-06', 'Scheduled'),
(6, 6, 6, '2026-12-07', 'Scheduled');

SELECT * FROM Appointments0;

/*=========================================================================================================*/

CREATE TABLE Medical_Records0 (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(255),
    prescription TEXT,
    treatment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients0(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Medical_Records0 (record_id, patient_id, doctor_id, diagnosis, prescription, treatment_date) VALUES
(1, 1, 1, 'Mild Hypertension', 'Amlodipine 5mg once daily', '2026-12-01'),
(2, 2, 2, 'Allergic Dermatitis', 'Cetirizine 10mg and Topical Cream', '2026-12-02'),
(3, 3, 3, 'Lower Back Strain', 'Paracetamol 500mg and Physiotherapy', '2026-11-20'),
(4, 4, 4, 'Seasonal Viral Fever', 'Dolo 650mg SOS and Hydration', '2026-11-25'),
(5, 5, 5, 'Migraine', 'Sumatriptan 50mg as needed', '2026-11-28'),
(6, 6, 6, 'Routine Health Checkup', 'Multivitamin supplements', '2026-11-30');

select * from Medical_Records0;

/*============================================================================================================*/

CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10, 2),
    payment_status ENUM('Paid', 'Pending', 'Cancelled') DEFAULT 'Pending',
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients0(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments0(appointment_id)
);

INSERT INTO Billing (invoice_id, patient_id, appointment_id, amount, payment_status, payment_date) VALUES
(1, 1, 1, 800.00, 'Paid', '2026-12-01'),
(2, 2, 2, 600.00, 'Paid', '2026-12-02'),
(3, 3, 3, 750.00, 'Cancelled', NULL),
(4, 4, 4, 500.00, 'Pending', NULL),
(5, 5, 5, 1000.00, 'Pending', NULL),
(6, 6, 6, 400.00, 'Paid', '2026-12-04');

select * from Billing;

/*=======================================================================================================*/

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

INSERT INTO Departments (department_id, department_name) VALUES
(1, 'Cardiology'),
(2, 'Dermatology'),
(3, 'Orthopedics'),
(4, 'Pediatrics'),
(5, 'Neurology'),
(6, 'General Medicine');

SELECT * FROM Departments;

/*=====================================================================================================*/

CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Doctor_Department (doctor_id, department_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6);

SELECT * FROM Doctor_Department;

/*===============================================================================================================*/

-- QUERY
-- 1. Implement CURD Operations
-- Add new name patients, doctor, appoinments
INSERT INTO Patients0 (name, dob, gender, phone_number, email, address, registration_date) 
VALUES ('Dharmik Berani', '1996-09-12', 'Male', '9825998877', 'db@example.com', '101 Prahlad Nagar, Ahmedabad', '2026-12-04');

INSERT INTO Doctors (name, specialization, phone_number, email, available_days, consultation_fee) 
VALUES ('Vidhi', 'Cardiology', '9825887766', 'Vidhi@hospital.com', 'Tue, Thu, Sat', 1200.00);

INSERT INTO Appointments0 (patient_id, doctor_id, appointment_date, status)
VALUES (7, 7, '2026-12-10', 'Scheduled');

-- Update Patient details change address
-- 1.2 Update patient details when they change addresses
UPDATE Patients0 SET address = '99 Bodakdev, Ahmedabad' WHERE patient_id = 1;

-- 1.3 Delete cancelled appointments older than 6 months
DELETE FROM Appointments0 WHERE status = 'Cancelled' AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- 2. use sql clauses where, having, limit
-- find all patients registered in the last year.
SELECT * FROM Patients0 WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- 2.2 Get the top 5 highest-paying patients
SELECT p.patient_id, p.name, SUM(b.amount) AS total_paid
FROM Patients0 p
JOIN Billing b ON p.patient_id = b.patient_id
WHERE b.payment_status = 'Paid'
GROUP BY p.patient_id, p.name
ORDER BY total_paid DESC
LIMIT 5;

-- Retrieve doctors who charge more than 1,000.
select * from Doctors where consultation_fee > 1000;

-- 3 Apply sql operators AND, OR, NOT
-- Find appointments where status = 'Scheduled' And doctor_id = 3.
SELECT * FROM Appointments0 WHERE status = 'Scheduled' AND doctor_id = 3;

-- Retrieve doctors who specialize in Cardiology OR Neurology.
SELECT * FROM Doctors WHERE specialization = 'Cardiology' OR specialization = 'Neurology';

-- Get patients who have NOT visited in the past year.
SELECT * FROM Patients0 
WHERE patient_id NOT IN (
    SELECT DISTINCT patient_id 
    FROM Appointments0 
    WHERE appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
      AND status = 'Completed'
);


-- 4.Sorting & Grouping Data ORDERBY, GROUPBY
-- List all doctors sorted by specialization.
SELECT * FROM Doctors ORDER BY specialization ASC;

-- Display the number of patients assigned to each doctor.
SELECT d.doctor_id, d.name, COUNT(DISTINCT a.patient_id) AS total_patients
FROM Doctors d
LEFT JOIN Appointments0 a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name;

-- Show total revenue generated per department.
SELECT dept.department_name, COALESCE(SUM(b.amount), 0) AS total_revenue
FROM Departments dept
LEFT JOIN Doctor_Department dd ON dept.department_id = dd.department_id
LEFT JOIN Appointments0 a ON dd.doctor_id = a.doctor_id
LEFT JOIN Billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'Paid'
GROUP BY dept.department_id, dept.department_name;

-- 5. Use Aggregate Functions SUM, AVG, MAX, MIN, COUNT
-- Find the total revenue collected.
SELECT SUM(amount) AS total_revenue_collected FROM Billing WHERE payment_status = 'Paid';

-- Calculate thye averge consulations fee.
SELECT AVG(consultation_fee) AS average_consultation_fee FROM Doctors;

-- 6. Establish Primary & foregin key relationships
-- Ensure medical records are linked to correct patients and doctors.
ALTER TABLE Medical_Records0
ADD CONSTRAINT fk_med_patient FOREIGN KEY (patient_id) REFERENCES Patients0(patient_id),
ADD CONSTRAINT fk_med_doctor FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id);

-- Establish relationships between invoices (Billing) and appointments
ALTER TABLE Billing
ADD CONSTRAINT fk_billing_appointment FOREIGN KEY (appointment_id) REFERENCES Appointments0(appointment_id);


-- 7.Implement Joins
-- Retrieve a list of doctors along with their epartments names using INNER JOIN.
SELECT d.doctor_id, d.name AS doctor_name, dept.department_name
FROM Doctors d
INNER JOIN Doctor_Department dd ON d.doctor_id = dd.doctor_id
INNER JOIN Departments dept ON dd.department_id = dept.department_id;

-- Get all patients who have completed appointments using LEFT JOIN
SELECT DISTINCT p.patient_id, p.name, a.appointment_date, a.status
FROM Patients0 p
LEFT JOIN Appointments0 a ON p.patient_id = a.patient_ID
WHERE a.status = 'Completed';

-- Find appoinments that have no payments using RIGHT JOIN.
SELECT a.appointment_id, a.patient_id, a.doctor_id, a.appointment_date, b.invoice_id, b.payment_status
FROM Billing b
RIGHT JOIN Appointments0 a ON b.appointment_id = a.appointment_id
WHERE b.invoice_id IS NULL OR b.payment_status != 'Paid';

-- 8.Use subqueries
-- Find doctors who have handled more than 50 patients.
SELECT * FROM Doctors 
WHERE doctor_id IN (
    SELECT doctor_id 
    FROM Appointments0 
    GROUP BY doctor_id 
    HAVING COUNT(DISTINCT patient_id) > 50
);

-- Get appointments where the doctor specializes in Dermatology
SELECT * FROM Appointments0 
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Doctors 
    WHERE specialization = 'Dermatology'
);


-- 9.Implement date & time function
-- Format treatment_date as DD-MM-YYYY
SELECT 
    record_id,
    patient_id,
    diagnosis,
    DATE_FORMAT(treatment_date, '%d-%m-%Y') AS formatted_treatment_date
FROM Medical_Records0;


-- 9.Use String Manipulation Functions
-- Convert all patient names to uppercase
SELECT 
    patient_id, 
    UPPER(name) AS uppercase_name 
FROM Patients0;

-- Trim whitespace from doctor names
SELECT 
    doctor_id, 
    TRIM(name) AS trimmed_doctor_name
FROM Doctors;

-- Replace missing phone numbers with "Not Available"
SELECT 
    patient_id, 
    name, 
    COALESCE(NULLIF(TRIM(phone_number), ''), 'Not Available') AS contact_number 
FROM Patients0;















     