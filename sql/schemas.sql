CREATE TABLE patients (
	patient_id INT PRIMARY KEY,
	name VARCHAR(100),
	age INT,
	gender VARCHAR(10)
);

CREATE TABLE doctors (
	doctor_id INT PRIMARY KEY,
	name VARCHAR(100),
	specialization VARCHAR(100)
);

CREATE TABLE visits (
	visit_id INT PRIMARY KEY,
	patient_id INT,
	doctor_id INT,
	disease VARCHAR(100),
	visit_date DATE,
	fees DECIMAL(10,2),

	FOREIGN KEY (patient_id)  REFERENCES patients(patient_id),
	FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
	
);