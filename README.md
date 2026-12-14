# Analysis of the Data Analyst Job Market Using SQL

## Introduction

I analysed data analyst job postings and what the market looks like for remote roles, using SQL. I was able to find out which jobs pay the most, which skills employers ask for most often, and which skills offer a strong combination of high-pay and job opportunities.

## Background

This is a practice project for me to apply my SQL skills and answer these five questions using real job posting data:

- What are the highest-paying remote data analyst jobs?
- What skills are required for high-paying jobs?
- Which skills are most requested by employers?
- Which skills have the highest average salaries?
- Which skills are worth learning based on demand and salary?

## Tools I Used

- PostgreSQL: To store the dataset across tables and run analytical queries.
- SQL: To filter, join, group, and aggregate job posting and skill records.
- Visual Studio Code: To write, organise, and execute SQL scripts.
- Git & GitHub: To track changes and publish the project (https://github.com/zayns-ml).

## The Analysis

### 1. Top-Paying Data Analyst Jobs

I looked at the highest-paying remote data analyst roles ranked by reported annual salary. The table below shows the highest two: 

| Company | Job Title | Annual Salary |
| --- | --- | --- |
| AT&T | Associate Director – Data Insights | $255,829.50 |
| Pinterest | Data Analyst, Marketing | $232,423 |

These results show that select remote data analyst roles pay well above $200K.

### 2. Skills Required for Top-Paying Jobs

I checked which skills appeared most frequently across the 10 highest-paying remote job postings.

| Skill | Job Postings |
| --- | --- |
| SQL | 8 |
| Python | 7 |
| Tableau | 6 |

SQL, Python, and Tableau stood out as the core technical skills tied to these top-paying listings.

### 3. Most In-Demand Skills

I counted how often skills appeared across remote data analyst job postings to see baseline employer demand.

| Skill | Job Postings |
| --- | --- |
| SQL | 7,291 |
| Excel | 4,611 |
| Python | 4,330 |
| Tableau | 3,745 |
| Power BI | 2,609 |

This is the top five and SQL leads by a wide margin, followed by Excel and Python, with Tableau and Power BI also heavily requested. For anyone aiming for core analyst roles, these are the skills to learn and prioritise.

### 4. Top-Paying Skills

I compared average salaries across skills to see which ones align with higher pay.

- Big data at scale stands out: PySpark had the highest average salary at around $208K—roughly $19K above the #2 skill and $66K above the median—pointing to a clear premium for large-scale data processing beyond basic Python.
- Production and delivery pay more than pure analysis: Skills tied to shipping, scaling, and engineering workflows—such as PySpark, Databricks, Kubernetes, GitLab, Bitbucket, and Jenkins—clustered near the top.
- Common core tools sit lower in the top 25: Skills like PostgreSQL, GCP, Scala, and Scikit-learn appeared near the lower end of the top 25 (around $121K–$125K), largely because they show up across a broader range of roles while rarer scale and DevOps skills pull the top averages higher.

### 5. Optimal Skills to Learn

To balance pay with real job volume, I compared demand counts and average salaries, filtering to skills with more than 10 job postings so small sample sizes would not skew the picture.

| Skill | Job Postings | Average Salary |
| --- | --- | --- |
| Go | 27 | $115,320 |
| Snowflake | 37 | $112,948 |
| Azure | 34 | $111,225 |
| Python | 236 | $101,397 |
| Tableau | 230 | $99,288 |
| SQL Server | 35 | $97,786 |

Go had the highest average salary in this filtered view, while Python and Tableau offered much higher posting counts. Cloud data platforms like Snowflake and Azure struck a solid middle ground between salary and demand.

Takeaway: High average pay does not always guarantee high job volume. Looking at both demand and salary together gives a much more realistic view of what to learn next.

## What I Learned
While working on this project, I practised:

- Using JOINs to connect job postings, companies, and skills tables.
- Writing CTEs (WITH) to keep multi-step queries readable and modular.
- Using aggregate functions like COUNT and AVG to summarise demand and pay.
- Grouping and sorting results with GROUP BY and ORDER BY.
- Filtering records cleanly with WHERE and minimum-posting thresholds.
- Managing database setup, table modifications, and analysis scripts in PostgreSQL.

## Conclusions

This project helped me improve my SQL skills and understand more about the data analyst job market.

The results showed that SQL, Python, and Tableau are among the skills required for high-paying data analyst jobs. Meanwhile, tools and platforms tied to scale and cloud infrastructure—such as PySpark, Snowflake, and Azure—are linked to higher pay.

Overall, the best skills to invest in depend on your goal, and weighing both job demand and salary helps make a smarter choice.
