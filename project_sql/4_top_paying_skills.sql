SELECT
    skills,
    ROUND (AVG (salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
   job_title_short = 'Data Analyst' 
   AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT 25; 

/*Here is a breakdown results for top paying skills
- PySpark is the outlier:$208k, $19k above #2 and $66k above the median — the premium is for big-data at scale, not just Python.
- Production beats pure analysis: The top pay clusters around shipping and scaling (PySpark, Databricks, Kubernetes, GitLab, Bitbucket, Jenkins) rather than just notebooks and modeling.
- Core skills pay less because they are common:PostgreSQL, GCP, Scala, and Scikit-learn sit at the bottom of this top-25 list ($121k-$125k) — they show up in many junior/mid roles, while rarer scale/DevOps skills pull the average up.
*/