 -- Treatment Rate by Company Size
 
 SELECT
    company_size_bucket,
    ROUND(AVG(seeks_treatment)*100,2) AS treatment_rate
FROM mental_health_clean
GROUP BY company_size_bucket;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

 -- benifits vs treatment
 
 SELECT
    has_benefits,
    ROUND(AVG(seeks_treatment)*100,2) AS treatment_rate
FROM mental_health_clean
GROUP BY has_benefits;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

 -- country wise support

SELECT
    Country,
    ROUND(AVG(has_benefits)*100,2) AS support_rate
FROM mental_health_clean
GROUP BY Country
ORDER BY support_rate DESC;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

-- family history impact

SELECT
    family_history_flag,
    ROUND(AVG(seeks_treatment)*100,2) AS treatment_rate
FROM mental_health_clean
GROUP BY family_history_flag;

--------------------------------------------------------------------------------------------------------------------------------------------------------------

select count(*) from mental_health_clean; 

--------------------------------------------------------------------------------------------------------------------------------------------------------------
