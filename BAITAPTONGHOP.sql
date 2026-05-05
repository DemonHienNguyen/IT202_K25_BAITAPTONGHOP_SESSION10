CREATE DATABASE `session10`;
USE `session10`;

CREATE TABLE `Patients`(
	`Patient_ID` 	 VARCHAR(5) 	PRIMARY KEY,
    `Full_Name`		 VARCHAR(100) 	NOT NULL,
    `Admission_Time` DATETIME 		DEFAULT(CURRENT_DATE())
);

CREATE TABLE `Vitals_Logs` (
	`Log_ID` 		 INT 			PRIMARY KEY 	AUTO_INCREMENT,
    `Patient_ID` 	 VARCHAR(5) 	NOT NULL,
    `Heart_Rate` 	 INT 			CHECK(`Heart_Rate` > 0),
    `Blood_Pressure` VARCHAR(10)  	NOT NULL,
    `Record_Time` 	 DATETIME 	  	DEFAULT(CURRENT_DATE()),
    CONSTRAINT `Fk_Patient_Log`
    FOREIGN KEY (`Patient_ID`) REFERENCES `Patients` (`Patient_ID`)
);

INSERT INTO `Patients` (`Patient_ID`, `Full_Name`, `Admission_Time`) 
VALUES
	('BN004', 'Trần Văn C', '1990-05-15'),
	('BN005', 'Phạm Thị D', '1985-08-20'),
	('BN006', 'Hoàng Văn E', '1992-12-01'),
	('BN007', 'Ngô Thị F', '1988-03-10'),
	('BN008', 'Đỗ Văn H', '1995-07-22');

INSERT INTO `Vitals_Logs` (`Patient_ID`, `Heart_Rate`, `Blood_Pressure`, `Record_Time`) 
VALUES
	('BN004', 75, '120/80', NOW()),
	('BN005', NULL, '110/70', NOW()),
	('BN006', 72, '130/85', NOW()),
	('BN007', 130, '115/75', NOW()),
	('BN008', NULL, '125/80', NOW());
    
CREATE INDEX `idx_Patient_Record` ON `vitals_logs`(`Patient_ID`, `Record_Time`);

CREATE OR REPLACE VIEW `ER_Dashboard_View`
AS
SELECT `Patient_ID`, 
		COALESCE(CAST(`Heart_Rate` AS CHAR), 'Pending') AS `Heart_Rate_Status`,
        `Blood_Pressure`,
        `Record_Time`,
        CASE
			WHEN `Heart_Rate` > 120 OR `Heart_Rate` < 50 THEN 'CRITICAL'
            ELSE 'STABLE'
		END AS `Urgency_Level`
FROM `vitals_logs`;
    

-- THAO TÁC 
UPDATE `er_dashboard_view`
SET `Heart_Rate_Status` = 'SIKIBIDI'
WHERE `Patient_ID`= 'BN004';
-- Error Code: 1348. Column 'Heart_Rate_Status' is not updatable
-- INSERT
INSERT INTO `er_dashboard_view`
VALUE
	('B009', NULL, '999/10',  NOW(), 'STABLE');
-- Error Code: 1348. Column 'Heart_Rate_Status' is not updatable
--  hỆ THỐNG CÓ CHẶN LỖI



