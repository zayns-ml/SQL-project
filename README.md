# Analysis of the Data Analyst Job Market Using SQL

## Introduction

This is a practice project for me to apply my SQL skills and to help job seekers in the data analysis field by answering these five questions using real job posting data in 2023:

- What are the highest-paying data analyst jobs?
- What skills are required for high-paying jobs?
- Which skills are most requested by employers?
- Which skills have the highest average salaries?
- Which skills are worth learning based on demand and salary?

## Tools I Used

- PostgreSQL: To store and query the data.
- SQL: To write queries.
- Visual Studio Code: To write, organise, and execute SQL scripts.
- Git & GitHub: To manage and publish my project.

## The Analysis

### 1. Top-Paying Data Analyst Jobs

I looked at the highest-paying data analyst roles ranked by reported annual salary using the query below:

````sql
SELECT	
SELECT	
	job_id,
	job_title,
	job_location,
	job_schedule_type,
	salary_year_avg,
	job_posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst' AND 
    job_location = 'Anywhere' AND 
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;
````
The result of the top 10 paying data analyst roles spans from $184,000,with the highest being **$650,000**!

![result](Assests/photo_2026-12-15_14-04-04.jpg)

### 2. Skills Required for Top-Paying Jobs

I checked which skills appeared most frequently across the 10 highest-paying job postings.

| Skill | Job Postings |
| --- | --- |
| SQL | 8 |
| Python | 7 |
| Tableau | 6 |

Anyone aiming for high-paying data analyst roles, advanced proficiency in SQL is very essential. Python, and Tableau also stood out among the core technical skills required for top-paying jobs.

### 3. Most In-Demand Skills

I counted how often skills appeared across data analyst job postings to see baseline employer demand.

| Skill | Demand Count |
| --- | --- |
| SQL | 7,291 |
| Excel | 4,611 |
| Python | 4,330 |
| Tableau | 3,745 |
| Power BI | 2,609 |

This is the top five and SQL leads by a wide margin, followed by Excel and Python, with Tableau and Power BI also heavily requested. This again shows that SQL and Excel remain fundamental skills for data analyst.

### 4. Top-Paying Skills

I compared average salaries across skills to see which ones have higher pay.

![alt text](Assests/photo_2026-12-15_08-45-06.jpg)

- PySpark had the highest average salary at around $207K.
- PostgreSQL, GCP, Scala, and Scikit-learn sit at the bottom of this top-25 list ($121k-$125k)

This result shows that:
- Expertise in specialised skills such as in ML, data engineering, deployment, cloud computing,etc (e.g PySpark, Databricks, and Kubernetes) pay much higher than basic analysis skills.
- Common core skills have lower pay because they show up in many entry-level roles.

### 5. Optimal Skills to Learn

To balance pay with real job volume, I compared demand counts and average salaries.

| Skill | Job Postings | Average Salary |
| --- | --- | --- |
| Go | 27 | $115,320 |
| Snowflake | 37 | $112,948 |
| Azure | 34 | $111,225 |
| Python | 236 | $101,397 |
| Tableau | 230 | $99,288 |
| SQL Server | 35 | $97,786 |

Go had the highest average salary in this filtered view, while Python and Tableau offered much higher posting counts. Cloud data platforms like Snowflake and Azure struck a solid middle ground between salary and demand.

From this, we can conclude that high average pay does not always guarantee high job volume. Looking at both demand and salary together gives a much more realistic view of what to skills to learn next.

## What I Learned
While working on this project, I practised:

- Using JOINs to connect job postings, companies, and skills tables.
- Writing CTEs (WITH) to keep multi-step queries readable and modular.
- Using aggregate functions like COUNT and AVG to summarise demand and pay.
- Grouping and sorting results with GROUP BY and ORDER BY.
- Filtering records cleanly with WHERE and minimum-posting thresholds.
- Managing database setup, table modifications, and analysis scripts in PostgreSQL.

## Conclusions

The findings from this analysis is a useful guide for anyone seeking data analysis job to make a smarter choice of skills to invest in based on their goals and by weighing both job demand and their salary target.
