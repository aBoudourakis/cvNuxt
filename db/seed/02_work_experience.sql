-- 02_work_experience.sql
-- Seed: work experience and its bullet points (highlights).
-- Source: `experience` in cv/src/components/cv/cvData.ts,
-- checked against the live page at athinodoros.boudourakis.com.
-- Re-runnable: deleting the parents also deletes their highlights (ON DELETE CASCADE).
--
-- Bullet mapping:
--   plain string                 -> body
--   { name, url, description }   -> link_label = name, link_url = url, body = description

START TRANSACTION;

DELETE FROM work_experiences;

-- ---------------------------------------------------------------------------
-- Parents (dates: month precision -> first day of the month; year -> 1 January)
-- ---------------------------------------------------------------------------
INSERT INTO work_experiences
    (slug, job_title, company_name, company_url, location, employment_type,
     start_date, end_date, date_precision, sort_order)
VALUES
    ('dealio', 'Front-end Developer', 'Dealio Ltd.', 'https://dealio.ai/',
     'Limassol, Cyprus', NULL, '2023-07-01', '2026-10-01', 'month', 1),

    ('bernhard-schulte', 'Software Developer', 'Bernhard Schulte Shipmanagement', 'https://www.bs-shipmanagement.com/',
     'Limassol, Cyprus', NULL, '2021-05-01', '2023-06-01', 'month', 2),

    ('silensec', 'Front-end Developer', 'G&N Silensec Ltd. – CyberRanges', 'https://www.silensec.com/',
     'Limassol, Cyprus', NULL, '2017-07-01', '2021-04-01', 'month', 3),

    ('freelance', 'Web & Graphics Design - Brand Identity', 'Freelancer', NULL,
     NULL, 'freelance', '2011-01-01', '2017-01-01', 'year', 4);

-- ---------------------------------------------------------------------------
-- Look up the generated ids by slug (never hardcode ids)
-- ---------------------------------------------------------------------------
SET @dealio    := (SELECT id FROM work_experiences WHERE slug = 'dealio');
SET @bernhard  := (SELECT id FROM work_experiences WHERE slug = 'bernhard-schulte');
SET @silensec  := (SELECT id FROM work_experiences WHERE slug = 'silensec');
SET @freelance := (SELECT id FROM work_experiences WHERE slug = 'freelance');

-- ---------------------------------------------------------------------------
-- Highlights
-- ---------------------------------------------------------------------------
INSERT INTO work_experience_highlights (work_experience_id, position, body, link_label, link_url) VALUES
    (@dealio, 1, 'VueJS application development & maintenance of a risk management platform for the financial industry', NULL, NULL),
    (@dealio, 2, 'ReactJs & Flutter application development for version 2', NULL, NULL),
    (@dealio, 3, 'Graphics Design & Marketing Coordination', NULL, NULL),

    (@bernhard, 1, 'Intranet React development using Microsoft Sharepoint', NULL, NULL),
    (@bernhard, 2, 'Developed from scratch a web-application using NextJS for an internal client', NULL, NULL),

    (@silensec, 1, 'Developed the Cyber Range training platform using VueJS', NULL, NULL),
    (@silensec, 2, 'Carried out product gamification features design', NULL, NULL),
    (@silensec, 3, 'Led the Graphics Design team', NULL, NULL),
    (@silensec, 4, 'Co-directed a Cinematic trailer for the application', NULL, NULL),
    (@silensec, 5, 'YouTube link', 'Watch Cinematic Trailer', 'https://www.youtube.com/watch?v=-cYUbAW83so'),
    (@silensec, 6, 'UI Gamification Elements Design (Graphics and Audio)', NULL, NULL),
    (@silensec, 7, 'Product & content marketing regulation', NULL, NULL),
    (@silensec, 8, 'Acted as a content writer for microtransaction features', NULL, NULL),

    (@freelance, 1, 'Artist Portfolio website',     'Marios Vourgos',           'https://mariosvourgos.com'),
    (@freelance, 2, 'Oil and Gas company website',  'GDIE LTD',                 'https://GDIELTD.com/'),
    (@freelance, 3, 'Oil and Gas company website',  'CEB Business Development', 'https://cebbdevelopment.com/'),
    (@freelance, 4, 'Company website',              'Talis Limited',            'https://talislimited.com');

COMMIT;

-- Check (run after the file): rebuilds the section in page order
-- SELECT w.sort_order, w.company_name, w.job_title,
--        DATE_FORMAT(w.start_date, IF(w.date_precision = 'month', '%m.%Y', '%Y')) AS from_,
--        COALESCE(DATE_FORMAT(w.end_date, IF(w.date_precision = 'month', '%m.%Y', '%Y')), 'Present') AS to_,
--        h.position, COALESCE(h.link_label, h.body) AS shown_text, h.link_url
-- FROM work_experiences w
-- LEFT JOIN work_experience_highlights h ON h.work_experience_id = w.id
-- ORDER BY w.sort_order, h.position;
