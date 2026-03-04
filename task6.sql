CREATE INDEX idx_vacancies_area ON vacancies(area_id);
-- индекс для средней зп по региону в задании 3

CREATE INDEX idx_vacancies_published_at
    ON vacancies (published_at);
-- индекс для быстрого анализа по датам создания вакансий с задания 4

CREATE INDEX idx_resumes_created_фе
    ON resumes (created_at);
-- индекс для задания 4 для быстрого анализа по дате создания резюме

CREATE INDEX idx_responses_vacancy_created
    ON responses (vacancy_id, created_at);
-- индекс для задачи 5, для быстрого доступа к вакансиям и их датам создания