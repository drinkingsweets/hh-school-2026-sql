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

INSERT INTO vacancies(id, title, description, area_id, specialization_id,
                      compensation_from, compensation_to, currency, published_at, employer_name)
SELECT
    gs AS id,
    'Вакансия №' || gs AS title,
    'Описание вакансии №' || gs AS description,
    (random()*3)::int + 1 AS area_id,
    (random()*3)::int + 1 AS specialization_id,
    (random()*50000 + 50000)::int AS compensation_from,
    (random()*50000 + 100000)::int AS compensation_to,
    'RUB' AS currency,
    timestamp '2022-01-01 00:00:00' +
    random() * (timestamp '2025-12-31 23:59:59' - timestamp '2022-01-01 00:00:00') AS published_at,
    'Компания №' || ((gs % 100) + 1) AS employer_name
FROM generate_series(1, 10000) AS gs;

INSERT INTO resumes(id, area_id, specialization_id, created_at, candidate_name, description)
SELECT
    gs AS id,
    (random()*3)::int + 1 AS area_id,
    (random()*3)::int + 1 AS specialization_id,
    timestamp '2022-01-01 00:00:00' +
    random() * (timestamp '2025-12-31 23:59:59' - timestamp '2022-01-01 00:00:00') AS created_at,
    'Кандидат №' || gs AS candidate_name,
    'Описание резюме №' || gs AS description
FROM generate_series(1, 100000) AS gs;

INSERT INTO responses(vacancy_id, resume_id, created_at, status)
SELECT
    (random()*9999)::int + 1 AS vacancy_id,
    (random()*99999)::int + 1 AS resume_id,
    timestamp '2022-01-01 00:00:00' +
    random() * (timestamp '2025-12-31 23:59:59' - timestamp '2022-01-01 00:00:00') AS created_at,
    'new' AS status
FROM generate_series(1, 200000) AS gs;
