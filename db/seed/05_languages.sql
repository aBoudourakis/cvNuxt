-- 05_languages.sql
-- Seed: spoken languages.
-- Source: `languages` in cv/src/components/cv/cvData.ts,
-- checked against the live page at athinodoros.boudourakis.com.
-- Re-runnable: clears its own table first. No child tables.
--
-- "Russian & German" is split into one row per language, so each can have its own
-- level later. The page can still show them on one line by grouping on `proficiency`
-- (see the check query).
--
-- cefr_level is only set where the CV states it (Greek = native). Fill in the others
-- (e.g. English 'C1' or 'C2') if you want to show official levels.

START TRANSACTION;

DELETE FROM languages;

INSERT INTO languages (name, proficiency, cefr_level, sort_order) VALUES
    ('English', 'Fluent', NULL,     1),
    ('Greek',   'Native', 'native', 2),
    ('Russian', 'Basic',  NULL,     3),
    ('German',  'Basic',  NULL,     4);

COMMIT;

-- Check (run after the file): one line per level, like the live page
-- SELECT GROUP_CONCAT(name ORDER BY sort_order SEPARATOR ' & ') AS languages,
--        proficiency
-- FROM languages
-- WHERE is_published
-- GROUP BY proficiency
-- ORDER BY MIN(sort_order);
