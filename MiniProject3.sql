SHOW DATABASES;
DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db;
USE hospital_db;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    type VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

INSERT INTO departments VALUES 
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'General');

INSERT INTO doctors VALUES 
(1, 'Dr. Smith', 1),
(2, 'Dr. Jane', 2),
(3, 'Dr. Lee', 3);

INSERT INTO patients VALUES 
(1, 'Alice', 'Female', 28),
(2, 'Bob', 'Male', 35),
(3, 'Charlie', 'Male', 42),
(4, 'Diana', 'Female', 30);

INSERT INTO appointments VALUES 
(1, 1, 1, '2025-08-01', 'Routine'),
(2, 2, 2, '2025-08-01', 'Emergency'),
(3, 1, 1, '2025-08-02', 'Routine'),
(4, 3, 3, '2025-08-03', 'Routine');

SELECT p.patient_id, p.name AS patient_name, a.appointment_date, a.type
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id;

SELECT * FROM appointments
WHERE appointment_date BETWEEN '2025-08-01' AND '2025-08-05';

SELECT d.name AS department, COUNT(*) AS visit_count
FROM appointments a
JOIN doctors doc ON a.doctor_id = doc.doctor_id
JOIN departments d ON doc.department_id = d.department_id
GROUP BY d.name;

SELECT doc.doctor_id, doc.name AS doctor_name, a.appointment_id, a.appointment_date
FROM doctors doc
LEFT JOIN appointments a ON doc.doctor_id = a.doctor_id
UNION
SELECT doc.doctor_id, doc.name, a.appointment_id, a.appointment_date
FROM appointments a
RIGHT JOIN doctors doc ON doc.doctor_id = a.doctor_id;

SELECT appointment_date, COUNT(*) AS total_appointments
FROM appointments
GROUP BY appointment_date;

SELECT 
  appointment_id,
  patient_id,
  doctor_id,
  appointment_date,
  type,
  CASE
    WHEN type = 'Emergency' THEN 'Critical'
    ELSE 'Normal'
  END AS priority
FROM appointments;

SELECT * FROM appointments WHERE type = 'Routine'
UNION
SELECT * FROM appointments WHERE type = 'Emergency';
