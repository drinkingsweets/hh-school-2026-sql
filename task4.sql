-- месяц с наибольшим количеством вакансий и месяц с наибольшим количеством резюме
-- уточнение: берем месяц с Самым большим количеством вакансий/резюме за все года, т.е. рекордное значение

WITH vacancy_max AS (
    SELECT date_trunc('month', published_at)::DATE AS month,
           count(*) total_vacancies
    FROM vacancies
    GROUP BY month
),
resume_max AS (
    SELECT date_trunc('month', created_at)::DATE AS month,
           count(*) total_resumes
    FROM resumes
    group by month)
SELECT
    (SELECT month
     FROM vacancy_max
     ORDER BY total_vacancies DESC, month
     LIMIT 1) AS max_vacancies_month,
    (SELECT month
     FROM resume_max
     ORDER BY total_resumes DESC, month
     LIMIT 1) AS max_resumes_month;