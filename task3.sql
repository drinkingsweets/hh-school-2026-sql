-- запрос для получения средних значений по регионам

SELECT area_id, round(avg(compensation_from), 3) average_compensation_from,
       round(avg(compensation_to), 3) average_compensation_to,
       round(avg((coalesce(compensation_from, compensation_to)
       + coalesce(compensation_to, compensation_from)) / 2.0), 3) average_compensation
FROM vacancies
WHERE compensation_from IS NOT NULL OR compensation_to IS NOT NULL
GROUP BY area_id;
