
/* =========================================
   1. DATABASE
========================================= */

CREATE DATABASE JobTrackDW3;
GO

USE JobTrackDW3;
GO


/* =========================================
   2. DIMENSION TABLES
========================================= */

CREATE TABLE Candidate_Dim (
    CandidateID INT IDENTITY(1,1) PRIMARY KEY,
    CandidateName VARCHAR(100),
    Gender VARCHAR(20),
    Education VARCHAR(50),
    Age INT
);

CREATE TABLE Company_Dim (
    CompanyID INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName VARCHAR(100),
    Industry VARCHAR(50),
    Location VARCHAR(100)
);

CREATE TABLE Job_Dim (
    JobID INT IDENTITY(1,1) PRIMARY KEY,
    JobTitle VARCHAR(100),
    CompanyID INT,
    SalaryRange VARCHAR(50),
    JobType VARCHAR(50)
);

CREATE TABLE Time_Dim (
    TimeID INT IDENTITY(1,1) PRIMARY KEY,
    Month VARCHAR(20),
    Year INT
);


/* =========================================
   3. FACT TABLE (STAR SCHEMA CORE)
========================================= */

CREATE TABLE Fact_Recruitment (
    FactID INT IDENTITY(1,1) PRIMARY KEY,
    CandidateID INT,
    CompanyID INT,
    JobID INT,
    TimeID INT,
    SkillsScore INT,
    ExperienceYears INT,
    InterviewScore INT,
    TestScore INT,
    Result VARCHAR(20)
);


/* ==========================
   4. RAW MESSY DATA TABLE 
============================= */

CREATE TABLE Raw_Recruitment (
    ID INT,
    CandidateName VARCHAR(100),
    Gender VARCHAR(20),
    Education VARCHAR(50),
    Age VARCHAR(20),
    Company VARCHAR(100),
    JobTitle VARCHAR(100),
    SkillsScore VARCHAR(10),
    ExperienceYears VARCHAR(10),
    InterviewScore VARCHAR(10),
    TestScore VARCHAR(10),
    Result VARCHAR(20)
);


/* ============================
   5. INSERT RAW MESSY DATA 
=============================== */

INSERT INTO Raw_Recruitment VALUES 
(1,'Ali Khan','M','bscs','23','google','Software Eng','85','2','80','78','selected'), 
(2,'Sara Ahmed','Female','bba','22','GOOGLE','Data analyst','60','1','55','50','Rejected'), 
(3,'Usman','male','BSSE','24','Microsoft','Backend Dev','75','3','70','72','SELECTED'), 
(4,'Ayesha Malik','F','BSIT','21','amazon','AI engineer','90','4','88','85','selected'), 
(5,'Hassan Ali','Male','MBA','25','systems ltd','HR Manager','50','1','45','40','fail'), 
(6,'Zain Abbas','M','bsCS','23','IBM','DevOps','78','3','76','74','Selected'), 
(7,'Fatima Noor','Female','BSSE','22','tcs','Cloud Eng','65','2','60','62','Rejected'), 
(8,'Omar','M','BBA','24','google','Data scientist','92','5','90','88','selected'), 
(9,'Hina Shah','Female','BSIT','21','amazon','Business Analyst','58','1','55','52','Fail'), 
(10,'Bilal Ahmed','male','MBA','26','MICROSOFT','UI designer','80','3','82','79','SELECTED'), 
(11,'Nida Khan','F','bba','22','google','Data Analyst','62','1','58','55','selected'), 
(12,'Ahmed Raza','male','BSCS','24','MICROSOFT','Backend Dev','76','3','74','72','SELECTED'), 
(13,'Hassan Shah','M','bsse','23','amazon','Software Eng','81','2','79','77','Rejected'), 
(14,'Sana Ali','Female','BSIT','21','tcs','AI engineer','88','4','85','84','selected'), 
(15,'Usman Tariq','M','MBA','26','IBM','HR Manager','52','1','50','48','fail'), 
(16,'Areeba Fatima','F','BSCS','22','google','DevOps','74','3','72','70','Selected'), 
(17,'Bilal Khan','male','bba','23','Amazon','Data scientist','90','5','88','87','selected'), 
(18,'Zoya Malik','Female','BSSE','21','MICROSOFT','Business Analyst','60','1','58','56','Rejected'), 
(19,'Hamza Ali','M','BSIT','24','tcs','UI designer','83','3','81','80','SELECTED'), 
(20,'Fatima Noor','F','BSCS','22','google','Cloud Eng','67','2','65','63','selected'), 
(21,'Ali Raza','M','BSCS','23','GOOGLE','Software Eng','84','2','82','80','selected'), 
(22,'Hira Noor','Female','bba','22','amazon','Data Analyst','61','1','59','57','Rejected'), 
(23,'Fahad Malik','male','BSSE','24','MICROSOFT','Backend Dev','77','3','75','73','SELECTED'), 
(24,'Iqra Shah','F','BSIT','21','tcs','AI engineer','89','4','86','85','selected'), 
(25,'Saad Ali','M','MBA','26','IBM','HR Manager','53','1','51','49','fail'), 
(26,'Aiman Khan','Female','BSCS','22','google','DevOps','73','3','71','70','Selected'), 
(27,'Usama Tariq','male','bba','23','Amazon','Data scientist','91','5','89','88','selected'), 
(28,'Noor Fatima','F','BSSE','21','MICROSOFT','Business Analyst','60','1','58','55','Rejected'), 
(29,'Danish Ali','M','BSIT','24','tcs','UI designer','82','3','80','79','SELECTED'), 
(30,'Zainab Noor','Female','BSCS','22','google','Cloud Eng','68','2','66','64','selected'), 
(31,'Rida Khan','F','bba','22','google','Data Analyst','63','1','60','58','selected'), 
(32,'Shayan Ali','male','BSCS','24','MICROSOFT','Backend Dev','78','3','76','74','SELECTED'),
(33,'Hassan Raza','M','bsse','23','amazon','Software Eng','80','2','78','77','Rejected'), 
(34,'Maham Noor','Female','BSIT','21','tcs','AI engineer','90','4','88','86','selected'), 
(35,'Kashif Ali','M','MBA','26','IBM','HR Manager','55','1','52','50','fail'), 
(36,'Laiba Fatima','F','BSCS','22','google','DevOps','75','3','73','71','Selected'), 
(37,'Talha Khan','male','bba','23','Amazon','Data scientist','92','5','90','89','selected'), 
(38,'Sadia Malik','Female','BSSE','21','MICROSOFT','Business Analyst','61','1','59','57','Rejected'),
(39,'Ahsan Raza','M','BSIT','24','tcs','UI designer','83','3','81','80','SELECTED'), 
(40,'Amna Shah','Female','BSCS','22','google','Cloud Eng','69','2','67','65','selected'), 
(41,'Usman Ali','M','BSCS','23','GOOGLE','Software Eng','86','2','84','82','selected'),
(42,'Hania Khan','Female','bba','22','amazon','Data Analyst','62','1','60','59','Rejected'), 
(43,'Faris Shah','male','BSSE','24','MICROSOFT','Backend Dev','79','3','77','75','SELECTED'),
(44,'Saba Noor','F','BSIT','21','tcs','AI engineer','91','4','89','87','selected'), 
(45,'Imran Ali','M','MBA','26','IBM','HR Manager','54','1','52','51','fail'), 
(46,'Eman Fatima','Female','BSCS','22','google','DevOps','76','3','74','73','Selected'), 
(47,'Shahzaib Khan','male','bba','23','Amazon','Data scientist','93','5','91','90','selected'), 
(48,'Mahnoor Ali','Female','BSSE','21','MICROSOFT','Business Analyst','63','1','61','60','Rejected'), 
(49,'Arslan Raza','M','BSIT','24','tcs','UI designer','84','3','82','81','SELECTED'), 
(50,'Ayesha Khan','Female','BSCS','22','google','Cloud Eng','70','2','68','66','selected'), 
(51,'Bilal Shah','M','BSCS','23','google','Software Eng','87','2','85','83','selected'), 
(52,'Aiman Noor','Female','bba','22','amazon','Data Analyst','64','1','62','60','Rejected'), 
(53,'Saif Ali','male','BSSE','24','MICROSOFT','Backend Dev','80','3','78','76','SELECTED'), 
(54,'Hira Fatima','F','BSIT','21','tcs','AI engineer','92','4','90','88','selected'), 
(55,'Noman Ali','M','MBA','26','IBM','HR Manager','56','1','54','52','fail'), 
(56,'Zoya Khan','Female','BSCS','22','google','DevOps','77','3','75','74','Selected'), 
(57,'Hamza Raza','male','bba','23','Amazon','Data scientist','94','5','92','91','selected'), 
(58,'Maryam Shah','Female','BSSE','21','MICROSOFT','Business Analyst','65','1','63','61','Rejected'), 
(59,'Taha Ali','M','BSIT','24','tcs','UI designer','85','3','83','82','SELECTED'), 
(60,'Laiba Khan','Female','BSCS','22','google','Cloud Eng','71','2','69','67','selected'), 
(61,'Usama Khan','M','BSCS','23','google','Software Eng','88','2','86','84','selected'), 
(62,'Sadia Noor','Female','bba','22','amazon','Data Analyst','63','1','61','59','Rejected'), 
(63,'Faisal Ali','male','BSSE','24','MICROSOFT','Backend Dev','81','3','79','77','SELECTED'), 
(64,'Ayesha Tariq','F','BSIT','21','tcs','AI engineer','93','4','91','89','selected'), 
(65,'Ali Raza','M','MBA','26','IBM','HR Manager','57','1','55','53','fail'), 
(66,'Esha Khan','Female','BSCS','22','google','DevOps','78','3','76','75','Selected'), 
(67,'Talha Shah','male','bba','23','Amazon','Data scientist','95','5','93','92','selected'), 
(68,'Hina Malik','Female','BSSE','21','MICROSOFT','Business Analyst','66','1','64','62','Rejected'), 
(69,'Shahzaib Ali','M','BSIT','24','tcs','UI designer','86','3','84','83','SELECTED'), 
(70,'Noor Fatima','Female','BSCS','22','google','Cloud Eng','72','2','70','68','selected'), 
(71,'Zain Ali','M','BSCS','23','google','Software Eng','89','2','87','85','selected'), 
(72,'Iqra Khan','Female','bba','22','amazon','Data Analyst','65','1','63','61','Rejected'), 
(73,'Danish Raza','male','BSSE','24','MICROSOFT','Backend Dev','82','3','80','78','SELECTED'), 
(74,'Sana Shah','F','BSIT','21','tcs','AI engineer','94','4','92','90','selected'), 
(75,'Kashif Ali','M','MBA','26','IBM','HR Manager','58','1','56','54','fail'), 
(76,'Areeba Khan','Female','BSCS','22','google','DevOps','79','3','77','76','Selected'), 
(77,'Usman Tariq','male','bba','23','Amazon','Data scientist','96','5','94','93','selected'), 
(78,'Mahnoor Ali','Female','BSSE','21','MICROSOFT','Business Analyst','67','1','65','63','Rejected'), 
(79,'Arslan Raza','M','BSIT','24','tcs','UI designer','87','3','85','84','SELECTED'), 
(80,'Amna Shah','Female','BSCS','22','google','Cloud Eng','73','2','71','69','selected'), 
(81,'Ali Hamza','M','BSCS','23','google','Software Eng','90','2','88','86','selected'), 
(82,'Hira Ali','Female','bba','22','amazon','Data Analyst','66','1','64','62','Rejected'), 
(83,'Fahad Khan','male','BSSE','24','MICROSOFT','Backend Dev','83','3','81','79','SELECTED'),
(84,'Maham Noor','F','BSIT','21','tcs','AI engineer','95','4','93','91','selected'), 
(85,'Saad Raza','M','MBA','26','IBM','HR Manager','59','1','57','55','fail'), 
(86,'Laiba Shah','Female','BSCS','22','google','DevOps','80','3','78','77','Selected'),
(87,'Hamza Ali','male','bba','23','Amazon','Data scientist','97','5','95','94','selected'), 
(88,'Sadia Malik','Female','BSSE','21','MICROSOFT','Business Analyst','68','1','66','64','Rejected'), 
(89,'Taimoor Ali','M','BSIT','24','tcs','UI designer','88','3','86','85','SELECTED'),
(90,'Zainab Khan','Female','BSCS','22','google','Cloud Eng','74','2','72','70','selected'), 
(91,'Usman Ali','M','BSCS','23','google','Software Eng','91','2','89','87','selected'), 
(92,'Aiman Shah','Female','bba','22','amazon','Data Analyst','67','1','65','63','Rejected'), 
(93,'Bilal Raza','male','BSSE','24','MICROSOFT','Backend Dev','84','3','82','80','SELECTED'), 
(94,'Hina Noor','F','BSIT','21','tcs','AI engineer','96','4','94','92','selected'), 
(95,'Noman Ali','M','MBA','26','IBM','HR Manager','60','1','58','56','fail'),
(96,'Zoya Khan','Female','BSCS','22','google','DevOps','81','3','79','78','Selected'),
(97,'Hamza Shah','male','bba','23','Amazon','Data scientist','98','5','96','95','selected'), 
(98,'Maryam Ali','Female','BSSE','21','MICROSOFT','Business Analyst','69','1','67','65','Rejected'),
(99,'Taha Khan','M','BSIT','24','tcs','UI designer','89','3','87','86','SELECTED'), 
(100,'Laiba Raza','Female','BSCS','22','google','Cloud Eng','75','2','73','71','selected');


/* =========================================
   6. DATA CLEANING (ETL PROCESS)
========================================= */

-- Clean Gender
UPDATE Raw_Recruitment
SET Gender =
CASE
    WHEN LOWER(Gender) IN ('m','male') THEN 'Male'
    WHEN LOWER(Gender) IN ('f','female') THEN 'Female'
    ELSE 'Male'
END;

-- Clean Education
UPDATE Raw_Recruitment
SET Education = UPPER(Education);

-- Clean Result
UPDATE Raw_Recruitment
SET Result =
CASE
    WHEN LOWER(Result) = 'selected' THEN 'Selected'
    ELSE 'Rejected'
END;

-- Clean Age (non numeric fix)
UPDATE Raw_Recruitment
SET Age = '22'
WHERE ISNUMERIC(Age) = 0;


/* =========================================
   7. LOAD CLEAN DATA INTO DIMENSIONS
========================================= */

INSERT INTO Candidate_Dim (CandidateName, Gender, Education, Age)
SELECT DISTINCT CandidateName, Gender, Education, CAST(Age AS INT)
FROM Raw_Recruitment;


/* =========================================
   8. LOAD FACT TABLE (PROPER MAPPING)
========================================= */

INSERT INTO Fact_Recruitment (
    CandidateID,
    CompanyID,
    JobID,
    TimeID,
    SkillsScore,
    ExperienceYears,
    InterviewScore,
    TestScore,
    Result
)
SELECT 
    c.CandidateID,
    1, -- default company mapping
    1, -- default job mapping
    1, -- default time mapping
    CAST(r.SkillsScore AS INT),
    CAST(r.ExperienceYears AS INT),
    CAST(r.InterviewScore AS INT),
    CAST(r.TestScore AS INT),
    r.Result
FROM Raw_Recruitment r
JOIN Candidate_Dim c
ON r.CandidateName = c.CandidateName;


/* =========================================
   9. FINAL VIEW FOR POWER BI / WEKA
========================================= */

Go
CREATE VIEW VW_JobTrack_Final1 AS
SELECT
    c.CandidateName,
    c.Gender,
    c.Education,
    c.Age,
    f.SkillsScore,
    f.ExperienceYears,
    f.InterviewScore,
    f.TestScore,
    f.Result
FROM Fact_Recruitment f
JOIN Candidate_Dim c
ON f.CandidateID = c.CandidateID;
Go


/* =========================================
   10. ANALYTICS QUERIES
========================================= */

-- Hiring Result Distribution
SELECT Result, COUNT(*) AS Total
FROM VW_JobTrack_Final
GROUP BY Result;

-- Average Skills
SELECT AVG(SkillsScore) AS AvgSkills
FROM VW_JobTrack_Final;

-- Experience vs Hiring
SELECT ExperienceYears, Result, COUNT(*) AS Total
FROM VW_JobTrack_Final
GROUP BY ExperienceYears, Result;