 -- fix invalid ages
 
 UPDATE mental_health_raw
SET Age = NULL
WHERE CAST(Age AS SIGNED) < 15
   OR CAST(Age AS SIGNED) > 80;
      
-- adding and updating clean gender column

ALTER TABLE mental_health_raw
ADD gender_clean VARCHAR(20);

UPDATE mental_health_raw
SET gender_clean =
CASE
    WHEN LOWER(Gender) IN ('male','m','man','cis male','male-ish','malr','mail')
        THEN 'Male'
    WHEN LOWER(Gender) IN ('female','f','woman','cis female','female ')
        THEN 'Female'
    ELSE 'Other'
END;
--------------------------------------------------------------------------------------------------------------------------------------------------------------

-- handling null/missing values

UPDATE mental_health_raw
SET self_employed = 'Unknown'
WHERE self_employed IS NULL;

UPDATE mental_health_raw
SET work_interfere = 'Unknown'
WHERE work_interfere IS NULL;

-- drop unnecessary column

ALTER TABLE mental_health_raw
DROP COLUMN comments;

 -- adding and updating company bucket size
 
 ALTER TABLE mental_health_raw
ADD company_size_bucket VARCHAR(20);

UPDATE mental_health_raw
SET company_size_bucket =
CASE
    WHEN no_employees IN ('1-5','6-25') THEN 'Startup'
    WHEN no_employees IN ('26-100','100-500') THEN 'Mid'
    ELSE 'Enterprise'
END;
--------------------------------------------------------------------------------------------------------------------------------------------------------------

 -- creating binary flags

ALTER TABLE mental_health_raw
ADD seeks_treatment INT,
ADD has_benefits INT,
ADD remote_worker INT,
ADD family_history_flag INT;

UPDATE mental_health_raw
SET
    seeks_treatment = CASE WHEN treatment='Yes' THEN 1 ELSE 0 END,
    has_benefits = CASE WHEN benefits='Yes' THEN 1 ELSE 0 END,
    remote_worker = CASE WHEN remote_work='Yes' THEN 1 ELSE 0 END,
    family_history_flag = CASE WHEN family_history='Yes' THEN 1 ELSE 0 END;
  --------------------------------------------------------------------------------------------------------------------------------------------------------------

  -- creating a cleaned dataset
  
CREATE TABLE mental_health_clean AS
SELECT
    CAST(Age AS SIGNED) AS age,
    gender_clean,
    Country,
    family_history_flag,
    seeks_treatment,
    remote_worker,
    has_benefits,
    company_size_bucket,
    care_options,
    seek_help,
    wellness_program,
    anonymity
FROM mental_health_raw;
--------------------------------------------------------------------------------------------------------------------------------------------------------------

-- validate cleaned data

SELECT COUNT(*)
FROM mental_health_clean
WHERE age IS NULL;

SELECT gender_clean, COUNT(*)
FROM mental_health_clean
GROUP BY gender_clean;

SELECT seeks_treatment, COUNT(*)
FROM mental_health_clean
GROUP BY seeks_treatment;

--------------------------------------------------------------------------------------------------------------------------------------------------------------
