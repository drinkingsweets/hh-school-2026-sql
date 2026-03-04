-- заполнение бд

INSERT INTO areas(id, name) VALUES
(1, 'Москва'),
(2, 'Санкт-Петербург'),
(3, 'Новосибирск'),
(4, 'Екатеринбург');

INSERT INTO specializations(id, parent_id, name) VALUES
(1, NULL, 'Разработка'),
(2, 1, 'Backend'),
(3, 1, 'Frontend'),
(4, NULL, 'Аналитика данных');

INSERT INTO vacancies(title,description,area_id,specialization_id,compensation_from,compensation_to,currency,published_at,employer_id)
SELECT
    'Вакансия #'||gs::text,
    'Описание',
    ((random()*3)::int+1),
    ((random()*3)::int+1),
    (50000+random()*150000)::bigint,
    (100000+random()*200000)::bigint,
    'RUB',
    timestamp '2022-01-01' + random()*interval '1461 days',
    ((random()*999)+1)::bigint
FROM generate_series(1,10000) gs;

INSERT INTO resumes(area_id, specialization_id, created_at, candidate_name, description)
SELECT
    (random()*3)::int + 1 AS area_id,
    (random()*3)::int + 1 AS specialization_id,
    timestamp '2022-01-01' + random()*interval '1461 days',
    'Кандидат №' || gs AS candidate_name,
    'Описание резюме №' || gs AS description
FROM generate_series(1, 100000) AS gs;

WITH vac AS (SELECT id, published_at, row_number() OVER() rn FROM vacancies),
     res AS (SELECT id, created_at, row_number() OVER() rn FROM resumes)
INSERT INTO responses(vacancy_id,resume_id,created_at,status)
SELECT v.id, r.id,
       GREATEST(v.published_at + interval '1 day', r.created_at + interval '1 hour') + random()*interval '30 days',
       'new'
FROM vac v CROSS JOIN res r
WHERE v.rn<=20 AND r.rn<=10000
ORDER BY random() LIMIT 200000;
