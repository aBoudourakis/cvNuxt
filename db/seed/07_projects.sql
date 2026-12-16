-- 07_projects.sql
-- Seed: projects with their links, highlights and technologies.
-- Source: `projects` in cv/src/components/cv/cvData.ts,
-- checked against the live page at athinodoros.boudourakis.com.
-- Re-runnable: deleting the projects also deletes links, highlights and technologies (CASCADE).
-- Run after 03_skills.sql: the last step links technologies to skills by name.
--
-- Mapping from cvData.ts:
--   period '2026 – Present'   -> start 2026, end NULL
--   period '2016'             -> start = end = 2016 (finished; the page shows one year)
--   source/sourceUrl, source2/sourceUrl2, source3/sourceUrl3 -> project_links rows
--   a source with no URL (Fasouri) -> context (not shown on the live page today)
--   description               -> summary (InterPrice's stray line break removed)
--   bullets (COVID only)      -> project_highlights; the live page doesn't show them yet
--   technologies (string 'A · B' or array) -> one project_technologies row each

START TRANSACTION;

DELETE FROM projects;

-- ---------------------------------------------------------------------------
-- Projects (page order)
-- ---------------------------------------------------------------------------
INSERT INTO projects (slug, title, context, start_date, end_date, date_precision, summary, sort_order) VALUES
    ('familiar-js', 'Familiar JS package', NULL,
     '2026-01-01', NULL, 'year',
     'Open-source JavaScript package for configurable AI assistant experiences, covering package/API design, RAG integration, product design and developer-facing UX.',
     1),

    ('online-cv', 'Interactive Online CV & Portfolio', NULL,
     '2026-01-01', NULL, 'year',
     'Built an interactive React + Vite + TypeScript CV and portfolio application with Supabase, GitHub Pages hosting, GitHub Actions CI/CD, responsive theming, optimized media content, and “Clip” — a RAG-powered AI assistant using embeddings, semantic vector search and pgvector-backed retrieval to answer questions from curated personal and professional knowledge.',
     2),

    ('cyber-range', 'Cyber Range training platform', NULL,
     '2017-01-01', '2021-01-01', 'year',
     'Cyber security training platform used for National competitions in the Middle East and Africa',
     3),

    ('covid-shield-cyprus', 'COVID-19 Protective Face Shield Initiative — Cyprus', NULL,
     '2021-01-01', '2021-01-01', 'year',
     'One of the first 10 volunteers who helped form a grassroots 3D-printing initiative during the initial COVID-19 outbreak in Cyprus, which later expanded to more than 70 contributors producing protective face shields for hospitals, clinics and medical professionals.',
     4),

    ('interprice', 'InterPrice', NULL,
     '2020-01-01', '2020-01-01', 'year',
     'cryptocurrency wallet integration, peer-to-peer asset transfers, crypto-denominated lending, and digital currency payments',
     5),

    ('cut-research-payments', 'Research Projects and Payments Management System', NULL,
     '2017-01-01', '2017-01-01', 'year',
     'Web-based application for payments and research projects management.',
     6),

    ('pathfinder', 'Pathfinder — Digital Art & Audiovisual Production', NULL,
     '2016-01-01', '2016-01-01', 'year',
     'Original audiovisual artwork created for Skitali, a collaborative video-art project and digital archive supported by the Cyprus Ministry of Education and Culture',
     7),

    ('apsida-3d-heritage', '3D Modelling & Digitalization of Cultural Heritage content', NULL,
     '2016-01-01', '2016-01-01', 'year',
     '3D Models of Cultural Heritage content of Cyprus aggregated into Europeana',
     8),

    ('fasouri-management', 'Complete Management System - Fasouri Watermania Waterpark', 'Fasouri Watermania Waterpark',
     '2015-01-01', '2015-01-01', 'year',
     'Staff management - Stock Control - Machinery - Maintenance Management (Mobile First - Employees Tablets)',
     9);

-- ---------------------------------------------------------------------------
-- Look up the generated project ids by slug
-- ---------------------------------------------------------------------------
SET @familiar     := (SELECT id FROM projects WHERE slug = 'familiar-js');
SET @online_cv    := (SELECT id FROM projects WHERE slug = 'online-cv');
SET @cyber_range  := (SELECT id FROM projects WHERE slug = 'cyber-range');
SET @covid        := (SELECT id FROM projects WHERE slug = 'covid-shield-cyprus');
SET @interprice   := (SELECT id FROM projects WHERE slug = 'interprice');
SET @cut_payments := (SELECT id FROM projects WHERE slug = 'cut-research-payments');
SET @pathfinder   := (SELECT id FROM projects WHERE slug = 'pathfinder');
SET @apsida       := (SELECT id FROM projects WHERE slug = 'apsida-3d-heritage');
SET @fasouri      := (SELECT id FROM projects WHERE slug = 'fasouri-management');

-- ---------------------------------------------------------------------------
-- Links (Fasouri has none)
-- ---------------------------------------------------------------------------
INSERT INTO project_links (project_id, position, kind, label, url) VALUES
    (@familiar,     1, 'package', 'Published npm Package', 'https://www.npmjs.com/package/familiar-js'),
    (@online_cv,    1, 'website', 'Personal Project', 'https://athinodoros.boudourakis.com'),
    (@cyber_range,  1, 'website', 'Cyber Ranges', 'https://app.cyberranges.com'),
    (@covid,        1, 'article', 'News Page', 'https://en.philenews.com/local/citizens-make-hundreds-of-face-shields-per-day-for-limassol-hospital/'),
    (@covid,        2, 'other',   'Facebook Page', 'https://www.facebook.com/groups/872505479922591'),
    (@covid,        3, 'other',   'Photographic Footage', '/covid-shield-cyprus'),
    (@interprice,   1, 'website', 'InterPrice', 'https://interprice.io/'),
    (@interprice,   2, 'demo',    'Web3 fintech platform developed for selected affiliates', 'https://digicash.synapse.gr'),
    (@cut_payments, 1, 'website', 'Cyprus University of Technology', 'https://www.cut.ac.cy/'),
    (@pathfinder,   1, 'website', 'Skitali / nowwhat', 'https://nowwhat.com.cy/projects/skitali/aboudourakis/'),
    (@apsida,       1, 'website', 'APSIDA', 'https://apsida.cut.ac.cy/collections/show/141');

-- ---------------------------------------------------------------------------
-- Highlights (only the COVID project has bullets today)
-- ---------------------------------------------------------------------------
INSERT INTO project_highlights (project_id, position, body) VALUES
    (@covid, 1, 'One of the first 10 volunteers who helped form a grassroots 3D-printing initiative during the initial COVID-19 outbreak in Cyprus.'),
    (@covid, 2, 'Contributed to the production of protective face shields for hospitals, clinics and medical professionals.'),
    (@covid, 3, 'Supported an initiative that later expanded to more than 70 contributors.'),
    (@covid, 4, 'Designed the group’s logo used in communication channels.');

-- ---------------------------------------------------------------------------
-- Technologies (free text; skill_id is filled in by the next statement)
-- ---------------------------------------------------------------------------
INSERT INTO project_technologies (project_id, name, position) VALUES
    -- Familiar JS package
    (@familiar,     'TypeScript',                        1),
    (@familiar,     'Vite',                              2),
    (@familiar,     'Vitest',                            3),
    (@familiar,     'npm (published package)',           4),
    (@familiar,     'Pluggable RAG/AI Backends',         5),

    -- Interactive Online CV & Portfolio
    (@online_cv,    'React',                             1),
    (@online_cv,    'TypeScript',                        2),
    (@online_cv,    'Vite',                              3),
    (@online_cv,    'Supabase',                          4),
    (@online_cv,    'RAG',                               5),
    (@online_cv,    'pgvector',                          6),
    (@online_cv,    'GitHub Actions',                    7),
    (@online_cv,    'CI/CD',                             8),

    -- Cyber Range training platform
    (@cyber_range,  'Vue.js',                            1),
    (@cyber_range,  'Quasar Framework',                  2),
    (@cyber_range,  'D3.js',                             3),
    (@cyber_range,  'Adobe Photoshop',                   4),
    (@cyber_range,  'Adobe Illustrator',                 5),
    (@cyber_range,  'Adobe Audition',                    6),

    -- COVID-19 Protective Face Shield Initiative — Cyprus
    (@covid,        'Artillery Sidewinder X1',           1),
    (@covid,        'Cura Slicer',                       2),
    (@covid,        'Adobe Illustrator',                 3),

    -- InterPrice
    (@interprice,   'Vue.js',                            1),
    (@interprice,   'Quasar Framework',                  2),
    (@interprice,   'Flutter',                           3),
    (@interprice,   'Firebase',                          4),
    (@interprice,   'Ethers.js',                         5),
    (@interprice,   'Web3',                              6),

    -- Research Projects and Payments Management System
    (@cut_payments, 'PHP',                               1),
    (@cut_payments, 'SQL',                               2),
    (@cut_payments, 'AJAX',                              3),
    (@cut_payments, 'jQuery',                            4),

    -- Pathfinder — Digital Art & Audiovisual Production
    (@pathfinder,   'Steinberg Cubase',                  1),
    (@pathfinder,   'Adobe Premiere Pro',                2),
    (@pathfinder,   'Nikon Camera',                      3),
    (@pathfinder,   'BC Rich Beast NJ Electric Guitar',  4),
    (@pathfinder,   'Digitech GNX4',                     5),
    (@pathfinder,   'Custom-Built Cello',                6),
    (@pathfinder,   'Behringer B-1 Microphone',          7),

    -- 3D Modelling & Digitalization of Cultural Heritage content
    (@apsida,       'Autodesk Maya',                     1),
    (@apsida,       'Adobe Photoshop',                   2),

    -- Complete Management System - Fasouri Watermania Waterpark
    (@fasouri,      'HTML',                              1),
    (@fasouri,      'jQuery',                            2),
    (@fasouri,      'SQL',                               3),
    (@fasouri,      'AJAX',                              4);

-- ---------------------------------------------------------------------------
-- Link technologies to skills where the names match (UPDATE with a JOIN).
-- Unmatched names (e.g. 'Nikon Camera', 'RAG') keep skill_id = NULL.
-- ---------------------------------------------------------------------------
UPDATE project_technologies pt
JOIN skills s ON s.name = pt.name
SET pt.skill_id = s.id;

COMMIT;

-- Check 1 (run after the file): the Projects section as the page shows it
-- SELECT p.sort_order,
--        IF(p.end_date IS NULL, CONCAT(YEAR(p.start_date), ' – Present'),
--           IF(YEAR(p.start_date) = YEAR(p.end_date), YEAR(p.start_date),
--              CONCAT(YEAR(p.start_date), ' – ', YEAR(p.end_date)))) AS period,
--        p.title,
--        (SELECT GROUP_CONCAT(l.label ORDER BY l.position SEPARATOR ' | ')
--           FROM project_links l WHERE l.project_id = p.id) AS links,
--        (SELECT GROUP_CONCAT(t.name ORDER BY t.position SEPARATOR ' · ')
--           FROM project_technologies t WHERE t.project_id = p.id) AS technologies
-- FROM projects p
-- ORDER BY p.sort_order;
--
-- Check 2: which projects used a given skill (the reason for skill_id)
-- SELECT s.name AS skill, GROUP_CONCAT(p.title ORDER BY p.sort_order SEPARATOR ' | ') AS projects
-- FROM skills s
-- JOIN project_technologies pt ON pt.skill_id = s.id
-- JOIN projects p ON p.id = pt.project_id
-- GROUP BY s.id
-- ORDER BY COUNT(*) DESC, s.name;
