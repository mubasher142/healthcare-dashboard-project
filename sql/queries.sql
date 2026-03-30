
SELECT * FROM patients;

SELECT * FROM doctors;

SELECT * FROM visits;

TRUNCATE TABLE visits;
-- Combining all tables
SELECT 
	p.name AS patient_name,
	d.name AS doctor_name,
	v.disease,
	v.visit_date,
	v.fees
FROM visits v
JOIN patients p ON v.patient_id = p.patient_id
JOIN doctors d ON v.doctor_id = d.doctor_id;



--Getting Insights

--1 Total patients
SELECT COUNT(*) FROM patients;

--2 Most common disease
SELECT disease, COUNT(*)
FROM visits 
GROUP BY disease
ORDER BY COUNT(*) DESC;


--3 Most busy Doctor
SELECT d.name, COUNT(*) AS total_visits
FROM visits v
JOIN doctors d ON v.doctor_id = d.doctor_id
GROUP BY d.name
ORDER BY total_visits DESC;

--4. Total Revenue
SELECT SUM(fees) AS total_revenue FROM visits;


-- 5. Visits per day
SELECT visit_date, COUNT(*)
FROM visits
GROUP BY visit_date
ORDER BY visit_date;


-- Disease Dsitribution
SELECT disease, COUNT(*) FROM visits GROUP BY disease;


-- Doctor workload
SELECT doctor_id, COUNT(*) FROM visits GROUP BY doctor_id;


-- Patient frequency
SELECT patient_id, COUNT(*) FROM visits GROUP BY patient_id;
