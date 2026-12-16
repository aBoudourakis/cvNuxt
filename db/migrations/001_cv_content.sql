-- 001_cv_content.sql
-- CV content schema: profile, contact links, work experience, skills,
-- education, languages, certifications, projects and the "Beyond Work" page.
--
-- Conventions
--   tables      snake_case, plural            work_experiences
--   columns     snake_case                    company_name
--   keys        <singular>_id                 work_experience_id
--   booleans    is_ / has_                    is_published
--   DATE        *_date                        start_date
--   DATETIME    *_at                          created_at
--   constraints uq_ / fk_ / chk_ / idx_ + table + columns
--
-- Periods are stored as real dates (end_date NULL = "present") plus a
-- date_precision flag so "2021 – 2025" and "07.2023 – 10.2026" both format
-- correctly in the app without storing display strings.

SET NAMES utf8mb4;

-- ---------------------------------------------------------------------------
-- Profile (single row: header, summary, PDF link) and contact links
-- ---------------------------------------------------------------------------
CREATE TABLE profile (
    id            TINYINT UNSIGNED  NOT NULL DEFAULT 1,
    full_name     VARCHAR(150)      NOT NULL,
    headline      VARCHAR(150)      NOT NULL,             -- "Front-End Software Engineer"
    tagline       VARCHAR(200)      NULL,                 -- "React · Vue.js · Flutter"
    summary       TEXT              NULL,
    location      VARCHAR(150)      NULL,
    cv_pdf_url    VARCHAR(500)      NULL,                 -- "Download PDF"
    created_at    DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at    DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT chk_profile_single_row CHECK (id = 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE contact_links (
    id            INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    label         VARCHAR(150)      NOT NULL,
    url           VARCHAR(500)      NULL,                 -- NULL for plain text (e.g. phone)
    icon          ENUM('phone','email','linkedin','portfolio','github','npm') NOT NULL,
    sort_order    SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_published  BOOLEAN           NOT NULL DEFAULT TRUE,
    created_at    DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at    DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- ---------------------------------------------------------------------------
-- Work experience
-- ---------------------------------------------------------------------------
CREATE TABLE work_experiences (
    id               INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    slug             VARCHAR(100)      NOT NULL,
    job_title        VARCHAR(150)      NOT NULL,
    company_name     VARCHAR(150)      NOT NULL,
    company_url      VARCHAR(500)      NULL,
    location         VARCHAR(150)      NULL,
    employment_type  ENUM('full_time','part_time','contract','freelance','internship') NULL,
    start_date       DATE              NOT NULL,
    end_date         DATE              NULL,              -- NULL = present
    date_precision   ENUM('year','month','day') NOT NULL DEFAULT 'month',
    summary          TEXT              NULL,
    sort_order       SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_published     BOOLEAN           NOT NULL DEFAULT TRUE,
    created_at       DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_work_experiences_slug (slug),
    CONSTRAINT chk_work_experiences_dates CHECK (end_date IS NULL OR end_date >= start_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- One row per bullet. Covers both BulletItem shapes in cvData.ts:
-- a plain string (body only) and { name, url, description } (link_label, link_url, body).
CREATE TABLE work_experience_highlights (
    id                  INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    work_experience_id  INT UNSIGNED      NOT NULL,
    position            SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    body                TEXT              NOT NULL,
    link_label          VARCHAR(150)      NULL,
    link_url            VARCHAR(500)      NULL,
    PRIMARY KEY (id),
    KEY idx_work_experience_highlights_parent (work_experience_id, position),
    CONSTRAINT fk_work_experience_highlights_work_experience
        FOREIGN KEY (work_experience_id) REFERENCES work_experiences (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- ---------------------------------------------------------------------------
-- Technical skills (category -> skills)
-- ---------------------------------------------------------------------------
CREATE TABLE skill_categories (
    id            INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    slug          VARCHAR(100)      NOT NULL,             -- e.g. software-engineering
    name          VARCHAR(150)      NOT NULL,
    description   TEXT              NULL,
    sort_order    SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_published  BOOLEAN           NOT NULL DEFAULT TRUE,
    created_at    DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at    DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_skill_categories_slug (slug)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE skills (
    id                 INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    skill_category_id  INT UNSIGNED      NOT NULL,
    name               VARCHAR(100)      NOT NULL,
    proficiency        ENUM('familiar','proficient','advanced','expert') NULL,
    is_featured        BOOLEAN           NOT NULL DEFAULT FALSE,
    sort_order         SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_published       BOOLEAN           NOT NULL DEFAULT TRUE,
    created_at         DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at         DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_skills_category_name (skill_category_id, name),
    CONSTRAINT fk_skills_skill_category
        FOREIGN KEY (skill_category_id) REFERENCES skill_categories (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- ---------------------------------------------------------------------------
-- Education
-- ---------------------------------------------------------------------------
CREATE TABLE education_entries (
    id                INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    slug              VARCHAR(100)      NOT NULL,
    title             VARCHAR(200)      NOT NULL,         -- "MSc in Data Science and Engineering"
    degree            VARCHAR(50)       NULL,             -- "MSc"
    field_of_study    VARCHAR(150)      NULL,             -- "Data Science and Engineering"
    institution_name  VARCHAR(200)      NOT NULL,
    institution_url   VARCHAR(500)      NULL,
    location          VARCHAR(150)      NULL,
    status            ENUM('completed','in_progress','incomplete') NOT NULL DEFAULT 'completed',
    start_date        DATE              NOT NULL,
    end_date          DATE              NULL,
    date_precision    ENUM('year','month','day') NOT NULL DEFAULT 'year',
    thesis_title      VARCHAR(500)      NULL,
    grade             VARCHAR(50)       NULL,
    description       TEXT              NULL,
    sort_order        SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_published      BOOLEAN           NOT NULL DEFAULT TRUE,
    created_at        DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at        DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_education_entries_slug (slug),
    CONSTRAINT chk_education_entries_dates CHECK (end_date IS NULL OR end_date >= start_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- ---------------------------------------------------------------------------
-- Languages
-- ---------------------------------------------------------------------------
CREATE TABLE languages (
    id            INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    name          VARCHAR(100)      NOT NULL,             -- "English"
    proficiency   VARCHAR(50)       NOT NULL,             -- display label: "Fluent", "Native"
    cefr_level    ENUM('A1','A2','B1','B2','C1','C2','native') NULL,
    sort_order    SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_published  BOOLEAN           NOT NULL DEFAULT TRUE,
    created_at    DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at    DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_languages_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- ---------------------------------------------------------------------------
-- Certifications (also holds courses, seminars and awards via `kind`)
-- ---------------------------------------------------------------------------
CREATE TABLE certifications (
    id               INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    slug             VARCHAR(100)      NOT NULL,
    kind             ENUM('certification','course','seminar','award') NOT NULL DEFAULT 'certification',
    title            VARCHAR(300)      NOT NULL,
    subtitle         VARCHAR(200)      NULL,              -- "Microsoft Certificate of Achievement"
    issuer           VARCHAR(200)      NULL,              -- instructor / body: "Maximilian Schwarzmüller"
    platform         VARCHAR(150)      NULL,              -- "Udemy"
    issue_date       DATE              NULL,
    expiry_date      DATE              NULL,
    date_precision   ENUM('year','month','day') NOT NULL DEFAULT 'year',
    credential_id    VARCHAR(150)      NULL,
    credential_url   VARCHAR(500)      NULL,
    location         VARCHAR(150)      NULL,
    description      TEXT              NULL,
    sort_order       SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_published     BOOLEAN           NOT NULL DEFAULT TRUE,
    created_at       DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_certifications_slug (slug),
    KEY idx_certifications_kind (kind, issue_date),
    CONSTRAINT chk_certifications_dates CHECK (expiry_date IS NULL OR issue_date IS NULL OR expiry_date >= issue_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- ---------------------------------------------------------------------------
-- Projects
-- ---------------------------------------------------------------------------
CREATE TABLE projects (
    id              INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    slug            VARCHAR(100)      NOT NULL,
    title           VARCHAR(200)      NOT NULL,
    subtitle        VARCHAR(300)      NULL,
    context         VARCHAR(150)      NULL,               -- "Personal Project", "Published npm Package"
    role            VARCHAR(150)      NULL,
    start_date      DATE              NOT NULL,
    end_date        DATE              NULL,
    date_precision  ENUM('year','month','day') NOT NULL DEFAULT 'year',
    summary         TEXT              NULL,
    is_featured     BOOLEAN           NOT NULL DEFAULT FALSE,
    sort_order      SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_published    BOOLEAN           NOT NULL DEFAULT TRUE,
    created_at      DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_projects_slug (slug),
    CONSTRAINT chk_projects_dates CHECK (end_date IS NULL OR end_date >= start_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE project_highlights (
    id          INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    project_id  INT UNSIGNED      NOT NULL,
    position    SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    body        TEXT              NOT NULL,
    PRIMARY KEY (id),
    KEY idx_project_highlights_parent (project_id, position),
    CONSTRAINT fk_project_highlights_project
        FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Replaces source/sourceUrl, source2/sourceUrl2, source3/sourceUrl3.
CREATE TABLE project_links (
    id          INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    project_id  INT UNSIGNED      NOT NULL,
    position    SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    kind        ENUM('website','repository','package','demo','article','other') NOT NULL DEFAULT 'website',
    label       VARCHAR(150)      NOT NULL,
    url         VARCHAR(500)      NOT NULL,
    PRIMARY KEY (id),
    KEY idx_project_links_parent (project_id, position),
    CONSTRAINT fk_project_links_project
        FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Free-text technology names, optionally linked to a skill so you can ask
-- "which projects used Vue.js?" with a join.
CREATE TABLE project_technologies (
    project_id  INT UNSIGNED      NOT NULL,
    name        VARCHAR(100)      NOT NULL,
    skill_id    INT UNSIGNED      NULL,
    position    SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (project_id, name),
    KEY idx_project_technologies_skill (skill_id),
    CONSTRAINT fk_project_technologies_project
        FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE,
    CONSTRAINT fk_project_technologies_skill
        FOREIGN KEY (skill_id) REFERENCES skills (id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- ---------------------------------------------------------------------------
-- Beyond Work (sections -> items of different kinds)
-- ---------------------------------------------------------------------------
CREATE TABLE beyond_work_sections (
    id            INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    slug          VARCHAR(100)      NOT NULL,             -- music, art, interests, working-traits
    title         VARCHAR(150)      NOT NULL,
    description   TEXT              NULL,
    more_text     TEXT              NULL,                 -- InfoPopover content
    sort_order    SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_published  BOOLEAN           NOT NULL DEFAULT TRUE,
    created_at    DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at    DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_beyond_work_sections_slug (slug)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Shared columns for every item; kind-specific extras go in `tags` / `details`.
--   music_track : media_url = audio file, subtitle = type/genre, tags = instruments
--   artwork     : media_url = image, media_width/height, group_label = Physical / Digital
--   interest    : details = [{ "title": "...", "description": "..." }] for the popover
--   trait       : title + description
CREATE TABLE beyond_work_items (
    id                      INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    beyond_work_section_id  INT UNSIGNED      NOT NULL,
    slug                    VARCHAR(100)      NOT NULL,
    kind                    ENUM('music_track','artwork','interest','trait') NOT NULL,
    group_label             VARCHAR(100)      NULL,
    title                   VARCHAR(200)      NOT NULL,
    subtitle                VARCHAR(200)      NULL,
    description             TEXT              NULL,
    media_url               VARCHAR(500)      NULL,
    media_width             SMALLINT UNSIGNED NULL,
    media_height            SMALLINT UNSIGNED NULL,
    tags                    JSON              NULL,       -- ["Guitar", "Bass Guitar"]
    details                 JSON              NULL,
    sort_order              SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    is_published            BOOLEAN           NOT NULL DEFAULT TRUE,
    created_at              DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_beyond_work_items_section_slug (beyond_work_section_id, slug),
    KEY idx_beyond_work_items_section_order (beyond_work_section_id, sort_order),
    CONSTRAINT fk_beyond_work_items_section
        FOREIGN KEY (beyond_work_section_id) REFERENCES beyond_work_sections (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
