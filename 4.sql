create database SS10_4;
USE SS10_4;
-- Chi nhánh miền Bắc
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);
-- Chi nhánh miền Nam
CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);
CREATE VIEW National_Record_View AS
SELECT Record_ID, Patient_Name, Diagnosis, Record_Date, 'North' AS Branch_Name
FROM Records_North
UNION ALL
SELECT Record_ID, Patient_Name, Diagnosis, Record_Date, 'South' AS Branch_Name
FROM Records_South;
-- Chèn dữ liệu mẫu (Cố tình để trùng ID = 1)
INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28');
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');