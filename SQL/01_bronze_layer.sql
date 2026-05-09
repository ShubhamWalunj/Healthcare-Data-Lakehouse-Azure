/* ==============================================================================
   Script: 01_bronze_layer.sql
   Layer: Bronze (Raw Staging)
   Purpose: Creates the immutable landing zone for raw CSV ingestion. 
            All columns are defined as VARCHAR(MAX) to enforce schema-on-read 
            and prevent truncation errors during initial load.
============================================================================== */

-- Create Schema
CREATE SCHEMA bronze;
GO

-- 1. Raw Patients Master
CREATE TABLE bronze.Patients (
    PID VARCHAR(MAX), 
    FullName VARCHAR(MAX)
);

-- 2. Raw Doctors/Consultants Master
CREATE TABLE bronze.Doctors (
    DocID VARCHAR(MAX),
    DocName VARCHAR(MAX),
    Specialization VARCHAR(MAX)
);

-- 3. Raw Clinical Appointments (12,000 records)
CREATE TABLE bronze.Appointments (
    EncounterID VARCHAR(MAX),
    PatientID VARCHAR(MAX),
    DoctorID VARCHAR(MAX),
    EncounterDate VARCHAR(MAX),
    WasSurgery VARCHAR(MAX),
    RecoveryDays VARCHAR(MAX),
    PatientScore VARCHAR(MAX)
);

-- 4. Raw Financial Billing (5,000 records)
CREATE TABLE bronze.Billing (
    BillID VARCHAR(MAX),
    TotalAmount VARCHAR(MAX),
    PaymentStatus VARCHAR(MAX)
);