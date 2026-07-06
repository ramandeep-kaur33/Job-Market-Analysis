-- ============================================
-- PROJECT NAME : Tech Job Market Skills Demand Analysis
-- ============================================

-- Step 1: Database aur Table Setup
CREATE DATABASE job_analysis;
USE job_analysis;

CREATE TABLE job_postings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    job_title VARCHAR(255),
    company VARCHAR(255),
    experience VARCHAR(50),
    package_lacs VARCHAR(50),
    location VARCHAR(255),
    skills TEXT,
    post_url VARCHAR(500),
    post_time VARCHAR(50)
);

-- (Data import CSV se Table Data Import Wizard ke through kiya)

-- Step 2: Data Verification
SELECT COUNT(*) FROM job_postings;   -- Total rows: 20063
SELECT * FROM job_postings LIMIT 10;

-- Step 3: Analysis Queries

-- 3.1: Top 10 cities by job postings
SELECT location, COUNT(*) AS job_count
FROM job_postings
GROUP BY location
ORDER BY job_count DESC
LIMIT 10;

-- 3.2: Kitni jobs mein specific skills mention hui (keyword search)
SELECT 
    SUM(CASE WHEN skills LIKE '%Python%' THEN 1 ELSE 0 END) AS python_jobs,
    SUM(CASE WHEN skills LIKE '%SQL%' THEN 1 ELSE 0 END) AS sql_jobs,
    SUM(CASE WHEN skills LIKE '%Excel%' THEN 1 ELSE 0 END) AS excel_jobs,
    SUM(CASE WHEN skills LIKE '%Power BI%' THEN 1 ELSE 0 END) AS powerbi_jobs,
    SUM(CASE WHEN skills LIKE '%Machine Learning%' THEN 1 ELSE 0 END) AS ml_jobs
FROM job_postings;

-- 3.3: Experience level wise job count
SELECT experience, COUNT(*) AS job_count
FROM job_postings
GROUP BY experience
ORDER BY job_count DESC
LIMIT 15;

-- 3.4: Kitni jobs mein salary/package disclosed hai vs "Not disclosed"
SELECT 
    SUM(CASE WHEN package_lacs = 'Not disclosed' THEN 1 ELSE 0 END) AS not_disclosed,
    SUM(CASE WHEN package_lacs != 'Not disclosed' THEN 1 ELSE 0 END) AS disclosed
FROM job_postings;

-- 3.5: Freshers ke liye kitni opportunities hain
SELECT COUNT(*) AS fresher_jobs
FROM job_postings
WHERE experience LIKE '0-%' OR experience LIKE '1-%';