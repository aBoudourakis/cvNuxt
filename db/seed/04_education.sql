-- 04_education.sql
-- Seed: education entries.
-- Source: `education` and `certificates` ("Online Courses") in cv/src/components/cv/cvData.ts,
-- checked against the live page at athinodoros.boudourakis.com.
-- Re-runnable: clears its own table first. No child tables.
--
-- Clean-ups compared with cvData.ts:
--   "Cypus University of Technology"  -> "Cyprus University of Technology" (typo)
--   "Thesis: \"…\""                   -> thesis_title holds only the title; the app adds the label
--   "(partial studies)"               -> status = 'incomplete' instead of text in the institution name
--   "Online Courses" (was a certificate entry) -> education entry, in progress, no end date

START TRANSACTION;

DELETE FROM education_entries;

INSERT INTO education_entries
    (slug, title, degree, field_of_study, institution_name, institution_url, location,
     status, start_date, end_date, date_precision, thesis_title, description, sort_order)
VALUES
    ('msc-data-science-cut',
     'MSc in Data Science and Engineering', 'MSc', 'Data Science and Engineering',
     'Cyprus University of Technology', 'https://www.cut.ac.cy/', 'Limassol, Cyprus',
     'completed', '2021-01-01', '2025-01-01', 'year',
     'Multimodal Deep Learning for Predicting and Detecting Optimal Medical Conditions of a Patient',
     NULL, 1),

    ('bsc-computer-engineering-cut',
     'BSc in Computer Engineering & Informatics', 'BSc', 'Computer Engineering & Informatics',
     'Cyprus University of Technology', 'https://www.cut.ac.cy/', 'Limassol, Cyprus',
     'completed', '2013-01-01', '2017-01-01', 'year',
     NULL, NULL, 2),

    ('bsc-electrical-computer-engineering-auth',
     'BSc in Electrical and Computer Engineering', 'BSc', 'Electrical and Computer Engineering',
     'Aristotle University of Thessaloniki', 'https://www.auth.gr/en/', 'Thessaloniki, Greece',
     'incomplete', '2005-01-01', '2007-01-01', 'year',
     NULL, NULL, 3),

    ('udemy-online-courses',
     'Online Courses', NULL, NULL,
     'Udemy', 'https://www.udemy.com/', 'online',
     'in_progress', '2023-01-01', NULL, 'year',
     NULL, 'Certificates in Vue JS 2 / React / Next.js / Remix.js / Flutter & Dart', 4);

COMMIT;

-- Check (run after the file): rebuilds the section as the page shows it
-- SELECT sort_order,
--        CONCAT(YEAR(start_date), ' – ', COALESCE(YEAR(end_date), 'present')) AS period,
--        title,
--        CONCAT(institution_name, IF(status = 'incomplete', ' (partial studies)', '')) AS institution,
--        location,
--        IF(thesis_title IS NULL, NULL, CONCAT('Thesis: "', thesis_title, '"')) AS thesis,
--        description
-- FROM education_entries
-- ORDER BY sort_order;
