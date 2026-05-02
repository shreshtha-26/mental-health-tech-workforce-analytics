CREATE DATABASE mental_health_analytics;

USE mental_health_analytics;
--------------------------------------------------------------------------------------------------------------------------------------------------------------
CREATE TABLE mental_health_raw (
    Timestamp VARCHAR(100),
    Age VARCHAR(50),
    Gender VARCHAR(100),
    Country VARCHAR(100),
    state VARCHAR(100),
    self_employed VARCHAR(20),
    family_history VARCHAR(20),
    treatment VARCHAR(20),
    work_interfere VARCHAR(50),
    no_employees VARCHAR(50),
    remote_work VARCHAR(20),
    tech_company VARCHAR(20),
    benefits VARCHAR(50),
    care_options VARCHAR(50),
    wellness_program VARCHAR(50),
    seek_help VARCHAR(50),
    anonymity VARCHAR(50),
    leave_response VARCHAR(100),
    mental_health_consequence VARCHAR(50),
    phys_health_consequence VARCHAR(50),
    coworkers VARCHAR(50),
    supervisor VARCHAR(50),
    mental_health_interview VARCHAR(50),
    phys_health_interview VARCHAR(50),
    mental_vs_physical VARCHAR(50),
    obs_consequence VARCHAR(50),
    comments TEXT
);
--------------------------------------------------------------------------------------------------------------------------------------------------------------
SELECT count(*) FROM mental_health_raw;
