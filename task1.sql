-- спроектировать бд

CREATE TABLE areas(
    id BIGINT PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE specializations(
    id BIGINT PRIMARY KEY,
    parent_id BIGINT REFERENCES specializations(id),
    name TEXT NOT NULL
);

CREATE TABLE vacancies (
    id BIGINT PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    area_id BIGINT NOT NULL REFERENCES areas(id),
    specialization_id BIGINT REFERENCES specializations(id),
    compensation_from NUMERIC(12, 2),
    compensation_to NUMERIC(12, 2),
    currency CHAR(3) DEFAULT 'RUB',
    published_at TIMESTAMP NOT NULL,
    employer_name TEXT
);

CREATE TABLE resumes (
    id BIGINT PRIMARY KEY,
    area_id BIGINT NOT NULL REFERENCES areas(id),
    specialization_id BIGINT REFERENCES specializations(id),
    created_at TIMESTAMP NOT NULL,
    candidate_name TEXT,
    description TEXT
);

CREATE TABLE responses (
    id BIGSERIAL PRIMARY KEY,
    vacancy_id BIGINT NOT NULL REFERENCES vacancies(id),
    resume_id BIGINT NOT NULL REFERENCES resumes(id),
    created_at TIMESTAMP NOT NULL,
    status TEXT
);
