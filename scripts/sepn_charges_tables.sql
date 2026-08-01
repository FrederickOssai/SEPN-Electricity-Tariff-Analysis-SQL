-- codes to drop and create Database as needed--
DROP DATABASE IF EXISTS SEPN_charges_db;

CREATE DATABASE IF NOT EXISTS SEPN_charges_db;

USE SEPN_charges_db;



-- creating first tables SEPN ---
-- 1. Creating the sepn_charges_2022_23_tb table --
DROP TABLE IF EXISTS sepn_charges_2022_23_tb;
CREATE TABLE IF NOT EXISTS sepn_charges_2022_23_tb(
Name VARCHAR(10),
    Import_Super_Red_charge DECIMAL(10,3),
    Import_fixed_charge DECIMAL(12,2),
    Export_Super_Red_charge DECIMAL(10,3),
    Export_fixed_charge DECIMAL(12,2),
    PRIMARY KEY(Name)
);

-- 2. taking a peek into the structure of the table/ Confirmation succesful creation of sepn_charges_2022_23_tb --
SELECT *
FROM sepn_charges_2022_23_tb;

-- 3. Importing the csv data into the table -- Also writing code for values (' ') as Null
TRUNCATE sepn_charges_2022_23_tb;  -- eNSURE THE TABLE IS TRULY EMPTY
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2022_23.csv'
INTO TABLE sepn_charges_2022_23_tb
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Name,
 Import_Super_Red_charge,
 Import_fixed_charge,
 @Export_Super_Red_charge,
 Export_fixed_charge)
SET Export_Super_Red_charge = NULLIF(@Export_Super_Red_charge, '');

-- 4. Displaying the total Number of records in the table
SELECT COUNT(*)
FROM sepn_charges_2022_23_tb;

-- 5. taking a peek into the data imported into the table first 5 records --
SELECT *
FROM sepn_charges_2022_23_tb
LIMIT 5;


-- Creating the second Table --
-- 1. Creating the sepn_charges_2023_24_tb --
DROP TABLE IF EXISTS sepn_charges_2023_24_tb;
CREATE TABLE IF NOT EXISTS sepn_charges_2023_24_tb(
Name VARCHAR(10),
    Import_Super_Red_charge DECIMAL(10,3),
    Residual_Charging_Band TINYINT,
    Import_fixed_charge DECIMAL(12,2),
    Export_Super_Red_charge DECIMAL(10,3),
    Export_fixed_charge DECIMAL(12,2),
    PRIMARY KEY(Name)
);

-- 2. Confirming Sucessful creation of sepn_charges_2023_24_tb table
SELECT *
FROM sepn_charges_2023_24_tb;

-- 3. Importing the csv data into the table
TRUNCATE sepn_charges_2023_24_tb;  -- eNSURE THE TABLE IS TRULY EMPTY
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2023_24.csv'
INTO TABLE sepn_charges_2023_24_tb
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Name,
Residual_Charging_Band,
 Import_Super_Red_charge,
 Import_fixed_charge,
 Export_Super_Red_charge,
 Export_fixed_charge);


-- 4. DISPLAYING TOTAL NUMBER OF RECORDS IN THE TABLE ---
SELECT COUNT(*)
FROM sepn_charges_2023_24_tb;

-- 5. taking a peek into the data imported into the table first 5 records --
SELECT *
FROM sepn_charges_2023_24_tb
LIMIT 5;



-- Creating the third Table --
-- 1. Creating the sepn_charges_2024_25_tb --
DROP TABLE IF EXISTS sepn_charges_2024_25_tb;
CREATE TABLE IF NOT EXISTS sepn_charges_2024_25_tb(
Name VARCHAR(10),
    Import_Super_Red_charge DECIMAL(10,3),
    Residual_Charging_Band TINYINT,
    Import_fixed_charge DECIMAL(12,2),
    Export_Super_Red_charge DECIMAL(10,3),
    Export_fixed_charge DECIMAL(12,2),
    PRIMARY KEY(Name)
);

-- 2. Confirming Sucessful creation of sepn_charges_2023_24_tb table
SELECT *
FROM sepn_charges_2024_25_tb;

-- 3. Importing the csv data into the table
TRUNCATE sepn_charges_2024_25_tb;  -- eNSURE THE TABLE IS TRULY EMPTY
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2024_25.csv'
INTO TABLE sepn_charges_2024_25_tb
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Name,
Residual_Charging_Band,
 Import_Super_Red_charge,
 Import_fixed_charge,
 Export_Super_Red_charge,
 Export_fixed_charge);

-- 4. DISPLAYING TOTAL NUMBER OF RECORDS IN THE TABLE ---
SELECT COUNT(*)
FROM sepn_charges_2024_25_tb;

-- 5. taking a peek into the data imported into the table first 5 records --
SELECT *
FROM sepn_charges_2024_25_tb
LIMIT 5;

-- 2023/24 Non‑Final Demand
SELECT COUNT(*) AS non_final_demand_2023_24
FROM sepn_charges_2023_24_tb
WHERE Residual_Charging_Band = 0;

-- 2024/25 Non‑Final Demand
SELECT COUNT(*) AS non_final_demand_2024_25
FROM sepn_charges_2024_25_tb
WHERE Residual_Charging_Band = 0;

-- Extracting number of customers who are final demand-2023/23
SELECT COUNT(*) AS final_demand_2023_24
FROM sepn_charges_2023_24_tb
WHERE Residual_Charging_Band BETWEEN 1 AND 4;

-- Extracting number of customers who are final demand-2024/25
SELECT COUNT(*) AS final_demand_2024_25
FROM sepn_charges_2024_25_tb
WHERE Residual_Charging_Band BETWEEN 1 AND 4;

-- Extracting the residual band 2023_24 and
-- Import charges from each of the three tabless
SELECT sepn_23.Name AS sepn_23_Name,
sepn_23.Residual_Charging_band AS sepn_23_rcb,
sepn_22.Import_fixed_charge AS sepn_22_ifc, 
sepn_23.Import_fixed_charge AS sepn_23_ifc,
sepn_24.Import_fixed_charge AS sepn_24_ifc
FROM sepn_charges_2024_25_tb AS sepn_24,
	sepn_charges_2023_24_tb AS sepn_23,
    sepn_charges_2022_23_tb AS sepn_22
WHERE 1=1
	AND sepn_23.Name = sepn_22.Name
    AND sepn_23.Name = sepn_24.Name;
    
-- CREATING A TEMPORARY TABLE (VIEW) FOR IFC AND AFC --
DROP VIEW IF EXISTS Full_3_years_charges_tb;

CREATE VIEW Full_3_years_charges_vw AS
SELECT sepn_23.Name AS sepn_23_Name,
	sepn_23.Residual_Charging_band AS sepn_23_rcb,
	sepn_22.Import_fixed_charge AS sepn_22_ifc, 
	sepn_23.Import_fixed_charge AS sepn_23_ifc,
	sepn_24.Import_fixed_charge AS sepn_24_ifc,
    round((sepn_22.Import_fixed_charge/100),2)*365 AS sepn_22_afc,
    round((sepn_23.Import_fixed_charge/100),2)*365 AS sepn_23_afc,
    round((sepn_24.Import_fixed_charge/100),2)*365 AS sepn_24_afc
FROM sepn_charges_2024_25_tb AS sepn_24,
	sepn_charges_2023_24_tb AS sepn_23,
    sepn_charges_2022_23_tb AS sepn_22
WHERE 1=1
	AND sepn_23.Name = sepn_22.Name
    AND sepn_23.Name = sepn_24.Name;
    
-- Viewing the Temporary table created
SELECT *
FROM Full_3_years_charges_vw;


-- AGGREGATING THE CHARGES BASED ON BAND --
SELECT DISTINCT(COALESCE(sepn_23_rcb,0)) AS RCB,
				SUM(sepn_22_afc) AS total_sepn_22_afc,
                SUM(sepn_23_afc) AS total_sepn_23_afc,
                SUM(sepn_24_afc) AS total_sepn_24_afc
FROM Full_3_years_charges_vw
GROUP BY COALESCE(sepn_23_rcb,0)
ORDER BY COALESCE(sepn_23_rcb,0);

-- filtering to remove the zero band --
SELECT 
    COALESCE(sepn_23_rcb,0) AS RCB,
    SUM(sepn_22_afc) AS total_sepn_22_afc,
    SUM(sepn_23_afc) AS total_sepn_23_afc,
    SUM(sepn_24_afc) AS total_sepn_24_afc
FROM Full_3_years_charges_vw
WHERE COALESCE(sepn_23_rcb,0) > 0
GROUP BY RCB
ORDER BY RCB;

	









