-- получение id & title вакансий с >5 откликов за первую неделю

SELECT r.vacancy_id, v.title
FROM responses r
JOIN vacancies v ON r.vacancy_id = v.id
                        AND r.created_at < v.published_at + INTERVAL '7 days'
GROUP BY vacancy_id, v.title
HAVING count(*) > 5;
