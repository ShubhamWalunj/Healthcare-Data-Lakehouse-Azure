/* ==============================================================================
   Script: 02_silver_layer.sql
   Layer: Silver (Cleansed & Conformed)
   Purpose: Enforces strict data typing, sanitizes whitespace/casing anomalies, 
            and applies defensive NULL handling for missing source data.
============================================================================== */

-- Create Schema
CREATE SCHEMA silver;
GO

-- 1. Clean Patients (Handling 90% missing names securely)
CREATE TABLE silver.Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100)
);

INSERT INTO silver.Patients (PatientID, PatientName)
SELECT 
    CAST(TRIM(PID) AS INT), 
    COALESCE(TRIM(FullName), 'Unknown Patient') -- Safely handling PII gaps
FROM bronze.Patients;


-- 2. Clean Doctors
CREATE TABLE silver.Doctors (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100),
    Specialization VARCHAR(50)
);

INSERT INTO silver.Doctors (DoctorID, DoctorName, Specialization)
SELECT 
    CAST(TRIM(DocID) AS INT),
    TRIM(DocName),
    TRIM(UPPER(Specialization)) -- Standardizing department names
FROM bronze.Doctors;


-- 3. Clean Billing (Financial Casting)
CREATE TABLE silver.Billing (
    BillID INT PRIMARY KEY,
    TotalAmount DECIMAL(18,2)
);

INSERT INTO silver.Billing (BillID, TotalAmount)
SELECT 
    CAST(TRIM(BillID) AS INT),
    CAST(TRIM(TotalAmount) AS DECIMAL(18,2)) -- Preventing floating point errors
FROM bronze.Billing;


-- 4. Clean Appointments
CREATE TABLE silver.Appointments (
    EncounterID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    EncounterDate DATE,
    WasSurgery VARCHAR(10),
    RecoveryDays INT,
    PatientScore INT
);

INSERT INTO silver.Appointments 
SELECT 
    CAST(TRIM(EncounterID) AS INT),
    CAST(TRIM(PatientID) AS INT),
    CAST(TRIM(DoctorID) AS INT),
    CAST(TRIM(EncounterDate) AS DATE),
    TRIM(WasSurgery),
    CAST(TRIM(RecoveryDays) AS INT),
    CAST(TRIM(PatientScore) AS INT)
FROM bronze.Appointments;