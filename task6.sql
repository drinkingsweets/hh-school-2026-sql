CREATE INDEX idx_vacancies_area_spec
    ON vacancies (area_id, specialization_id);
-- составной индекс (area_id, specialization_id) ускоряет GROUP BY area_id
-- + WHERE specialization_id = X или GROUP BY area_id, specialization_id. требуется
-- для быстрой фильтрации по нужной зоне и специализации

CREATE INDEX idx_vacancies_published_at
    ON vacancies (published_at);
-- индекс для быстрого анализа по датам создания вакансий

CREATE INDEX idx_resumes_area_created
    ON resumes (area_id, created_at);
-- индекс для быстрой агрегации региона + дате, чтобы выбирать релевантные вакансии
-- в нужной геозоне

CREATE INDEX idx_responses_vacancy_created
    ON responses (vacancy_id, created_at);
-- индекс для задачи 5, для быстрого доступа к вакансиям и их датам создания