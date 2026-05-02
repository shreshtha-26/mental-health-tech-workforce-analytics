SELECT COUNT(*) AS total_rows
FROM mental_health_raw;

 -- Check Missing Values Across Key Columns

SELECT
    SUM(Age IS NULL) AS missing_age,
    SUM(Gender IS NULL) AS missing_gender,
    SUM(Country IS NULL) AS missing_country,
    SUM(self_employed IS NULL) AS missing_self_employed,
    SUM(treatment IS NULL) AS missing_treatment,
    SUM(work_interfere IS NULL) AS missing_work_interfere,
    SUM(benefits IS NULL) AS missing_benefits
FROM mental_health_raw;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

 -- Find Min/Max/Avg Age
 
 SELECT
    MIN(CAST(Age AS SIGNED)) AS min_age,
    MAX(CAST(Age AS SIGNED)) AS max_age,
    ROUND(AVG(CAST(Age AS SIGNED)),2) AS avg_age
FROM mental_health_raw;

--------------------------------------------------------------------------------------------------------------------------------------------------------------


 -- Find suspicious ages
 
 SELECT Age, COUNT(*) AS frequency
FROM mental_health_raw
WHERE CAST(Age AS SIGNED) < 15
   OR CAST(Age AS SIGNED) > 80
GROUP BY Age
ORDER BY CAST(Age AS SIGNED);

--------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Gender Messiness

SELECT Gender, COUNT(*) AS frequency
FROM mental_health_raw
GROUP BY Gender
ORDER BY frequency DESC;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

 -- Country Distribution
 
 SELECT Country, COUNT(*) AS respondents
FROM mental_health_raw
GROUP BY Country
ORDER BY respondents DESC;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

 -- Company size categories
 
 SELECT no_employees, COUNT(*) AS frequency
FROM mental_health_raw
GROUP BY no_employees
ORDER BY frequency DESC;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

 -- treatment distribution
 
 SELECT treatment, COUNT(*) AS frequency
FROM mental_health_raw
GROUP BY treatment;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

 -- mental health benifits
 
 SELECT benefits, COUNT(*) AS frequency
FROM mental_health_raw
GROUP BY benefits;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

 -- remote work distribution
 
 SELECT remote_work, COUNT(*) AS frequency
FROM mental_health_raw
GROUP BY remote_work;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

 -- family history distribution
 
 SELECT family_history, COUNT(*) AS frequency
FROM mental_health_raw
GROUP BY family_history;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

-- checking duplicate values

SELECT
    Age,
    Gender,
    Country,
    treatment,
    COUNT(*) AS duplicate_count
FROM mental_health_raw
GROUP BY
    Age, Gender, Country, treatment
HAVING COUNT(*) > 1;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

SELECT DISTINCT benefits FROM mental_health_raw;

SELECT DISTINCT work_interfere FROM mental_health_raw;

SELECT DISTINCT self_employed FROM mental_health_raw;

SELECT DISTINCT care_options FROM mental_health_raw;


--------------------------------------------------------------------------------------------------------------------------------------------------------------
