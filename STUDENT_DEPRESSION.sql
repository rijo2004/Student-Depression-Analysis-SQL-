use project_db;
show tables;
rename table `depression student dataset` to depression_student;

ALTER TABLE depression_student
RENAME COLUMN `Have you ever had suicidal thoughts ?` TO suicidal_thoughts;

ALTER TABLE depression_student
RENAME COLUMN `FamilyHistory` TO Family_History;

ALTER TABLE depression_student
RENAME COLUMN `Academic Pressure` TO academic_pressure;

ALTER TABLE depression_student
RENAME COLUMN `Study Satisfaction` TO study_satisfaction;

ALTER TABLE depression_student
RENAME COLUMN `Sleep Duration` TO sleep_duration;

ALTER TABLE depression_student
RENAME COLUMN `Dietary Habits` TO dietary_habits;

ALTER TABLE depression_student
RENAME COLUMN `Study Hours` TO study_hours;

ALTER TABLE depression_student
RENAME COLUMN `Financial Stress` TO financial_stress;


select * from depression_student;
#count of total row
SELECT COUNT(*) AS total_rows
FROM depression_student;
#finding null values
SELECT
    SUM(gender IS NULL) AS missing_gender,
    SUM(age IS NULL) AS missing_age,
    SUM(academic_pressure IS NULL) AS missing_academic_pressure,
    SUM(study_satisfaction IS NULL) AS missing_study_satisfaction,
    SUM(sleep_duration IS NULL) AS missing_sleep_duration,
    SUM(dietary_habits IS NULL) AS missing_dietary_habits,
    SUM(suicidal_thoughts IS NULL) AS missing_suicidal_thoughts,
    SUM(study_hours IS NULL) AS missing_study_hours,
    SUM(financial_stress IS NULL) AS missing_financial_stress,
    SUM(Family_History IS NULL) AS missing_family_history,
    SUM(depression IS NULL) AS missing_depression
FROM depression_student;
#finding duplicatwes
SELECT *,
       COUNT(*) AS duplicate_count
FROM depression_student
GROUP BY
    gender,
    age,
    academic_pressure,
    study_satisfaction,
    sleep_duration,
    dietary_habits,
    suicidal_thoughts,
    study_hours,
    financial_stress,
    Family_History,
    depression
HAVING COUNT(*) > 1;

# students count by gender
SELECT
    gender,
    COUNT(*) AS student_count
FROM depression_student
GROUP BY gender;
#student count based on their deperession status
SELECT
    depression,
    COUNT(*) AS student_count
FROM depression_student
GROUP BY depression;
#Depression status based on gender
SELECT
    gender,
    depression,
    COUNT(*) AS student_count
FROM depression_student
GROUP BY gender, depression
ORDER BY gender, depression;
#AVG age of students
SELECT
    AVG(age) AS average_age
FROM depression_student;
#AVG study hour
SELECT
    AVG(study_hours) AS average_study_hours
FROM depression_student;
#depression based on academic pressure
 SELECT
    academic_pressure,
    COUNT(*) AS student_count,
    SUM(depression = 'Yes') AS depressed_students
FROM depression_student
GROUP BY academic_pressure
ORDER BY academic_pressure;

#Depression Based on Study Satisfaction
SELECT
    study_satisfaction,
    COUNT(*) AS student_count,
    SUM(depression = 'Yes') AS depressed_students
FROM depression_student
GROUP BY study_satisfaction
ORDER BY study_satisfaction;

#Depression Based on Sleep Duration
SELECT
    sleep_duration,
    COUNT(*) AS student_count,
    SUM(depression = 'Yes') AS depressed_students
FROM depression_student
GROUP BY sleep_duration;
#Depression Based on Dietary Habits
SELECT
    dietary_habits,
    COUNT(*) AS student_count,
    SUM(depression = 'Yes') AS depressed_students
FROM depression_student
GROUP BY dietary_habits;

#Depression and Suicidal Thoughts
SELECT
    suicidal_thoughts,
    COUNT(*) AS student_count,
    SUM(depression = 'Yes') AS depressed_students
FROM depression_student
GROUP BY suicidal_thoughts;
#Depression and Family History
SELECT
    family_history,
    COUNT(*) AS student_count,
    SUM(depression = 'Yes') AS depressed_students
FROM depression_student
GROUP BY family_history;

#Depression Based on Financial Stress
SELECT
    financial_stress,
    COUNT(*) AS student_count,
    SUM(depression = 'Yes') AS depressed_students
FROM depression_student
GROUP BY financial_stress
ORDER BY financial_stress;
#Average Study Hours by Depression Status
SELECT
    depression,
    AVG(study_hours) AS average_study_hours
FROM depression_student
GROUP BY depression;
#Average Academic Pressure by Depression Status
SELECT
    depression,
    AVG(academic_pressure) AS average_academic_pressure
FROM depression_student
GROUP BY depression;
#Average Financial Stress by Depression Status
SELECT
    depression,
    AVG(financial_stress) AS average_financial_stress
FROM depression_student
GROUP BY depression;

#the Most Common Age Among Students
SELECT
    age,
    COUNT(*) AS student_count
FROM depression_student
GROUP BY age
ORDER BY student_count DESC;

#Overall Depression Percentage
SELECT
    ROUND(
        SUM(depression = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS depression_percentage
FROM depression_student;

#Depression Percentage by Gender
SELECT
    gender,
    COUNT(*) AS total_students,
    SUM(depression = 'Yes') AS depressed_students,
    ROUND(
        SUM(depression = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS depression_percentage
FROM depression_student
GROUP BY gender;

#Academic Pressure and Study Satisfaction by Gender
SELECT
    gender,
    ROUND(AVG(academic_pressure), 2) AS average_academic_pressure,
    ROUND(AVG(study_satisfaction), 2) AS average_study_satisfaction
FROM depression_student
GROUP BY gender;

use project_db;
select * from depression_student; 