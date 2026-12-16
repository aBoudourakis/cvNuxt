-- 03_skills.sql
-- Seed: technical skill categories and their skills.
-- Source: `skills` in cv/src/components/cv/cvData.ts,
-- checked against the live page at athinodoros.boudourakis.com (12 categories, 86 skills).
-- Re-runnable: deleting the categories also deletes their skills (ON DELETE CASCADE).
--
-- Slugs are the existing `id` values from cvData.ts, so anchors/keys stay stable.

START TRANSACTION;

DELETE FROM skill_categories;

-- ---------------------------------------------------------------------------
-- Categories (page order)
-- ---------------------------------------------------------------------------
INSERT INTO skill_categories (slug, name, sort_order) VALUES
    ('software-engineering',         'Software Engineering',                         1),
    ('frontend-architecture',        'Frontend Architecture',                        2),
    ('web-application-technologies', 'Frontend Architecture & Web Engineering',      3),
    ('engineering-quality',          'Engineering Quality',                          4),
    ('development-delivery',         'Development & Delivery',                       5),
    ('ai-assisted-engineering',      'AI-Assisted Engineering',                      6),
    ('ui-ux-visual-design',          'UI / UX & Visual Design',                      7),
    ('additional-development',       'Additional Development',                       8),
    ('machine-learning-data',        'Machine Learning & Data',                      9),
    ('3d-spatial-design',            '3D & Spatial Design',                         10),
    ('multimedia',                   'Multimedia',                                  11),
    ('platforms',                    'Platforms',                                   12);

-- ---------------------------------------------------------------------------
-- Look up the generated category ids by slug
-- ---------------------------------------------------------------------------
SET @sw         := (SELECT id FROM skill_categories WHERE slug = 'software-engineering');
SET @fe_arch    := (SELECT id FROM skill_categories WHERE slug = 'frontend-architecture');
SET @web_eng    := (SELECT id FROM skill_categories WHERE slug = 'web-application-technologies');
SET @quality    := (SELECT id FROM skill_categories WHERE slug = 'engineering-quality');
SET @delivery   := (SELECT id FROM skill_categories WHERE slug = 'development-delivery');
SET @ai         := (SELECT id FROM skill_categories WHERE slug = 'ai-assisted-engineering');
SET @design     := (SELECT id FROM skill_categories WHERE slug = 'ui-ux-visual-design');
SET @additional := (SELECT id FROM skill_categories WHERE slug = 'additional-development');
SET @ml         := (SELECT id FROM skill_categories WHERE slug = 'machine-learning-data');
SET @three_d    := (SELECT id FROM skill_categories WHERE slug = '3d-spatial-design');
SET @multimedia := (SELECT id FROM skill_categories WHERE slug = 'multimedia');
SET @platforms  := (SELECT id FROM skill_categories WHERE slug = 'platforms');

-- ---------------------------------------------------------------------------
-- Skills (sort_order restarts at 1 in each category)
-- proficiency / is_featured left at their defaults: not shown on the CV today
-- ---------------------------------------------------------------------------
INSERT INTO skills (skill_category_id, name, sort_order) VALUES
    -- Software Engineering
    (@sw,         'JavaScript',                           1),
    (@sw,         'TypeScript',                           2),
    (@sw,         'React',                                3),
    (@sw,         'Node.js',                              4),
    (@sw,         'Next.js',                              5),
    (@sw,         'Vue.js',                               6),
    (@sw,         'Dart',                                 7),
    (@sw,         'Swift',                                8),
    (@sw,         'Redux Toolkit',                        9),
    (@sw,         'HTML5',                               10),
    (@sw,         'CSS / SCSS',                          11),
    (@sw,         'Material UI (MUI)',                   12),
    (@sw,         'AG Grid',                             13),
    (@sw,         'Fluent UI',                           14),
    (@sw,         'Vuetify',                             15),
    (@sw,         'Quasar Framework',                    16),
    (@sw,         'Vite',                                17),

    -- Frontend Architecture
    (@fe_arch,    'Component Architecture',               1),
    (@fe_arch,    'State Management',                     2),
    (@fe_arch,    'Design Systems',                       3),
    (@fe_arch,    'Responsive Design',                    4),
    (@fe_arch,    'Accessibility',                        5),
    (@fe_arch,    'Frontend Performance Optimisation',    6),
    (@fe_arch,    'Cross-browser Development',            7),

    -- Frontend Architecture & Web Engineering
    (@web_eng,    'REST APIs',                            1),
    (@web_eng,    'GraphQL',                              2),
    (@web_eng,    'Server-Sent Events (SSE)',             3),
    (@web_eng,    'WebSocket',                            4),
    (@web_eng,    'MongoDB',                              5),
    (@web_eng,    'Real-time Applications',               6),
    (@web_eng,    'OAuth 2.0 / OpenID Connect (OIDC)',    7),
    (@web_eng,    'Keycloak',                             8),

    -- Engineering Quality
    (@quality,    'Jest',                                 1),
    (@quality,    'Vitest',                               2),
    (@quality,    'Mocha',                                3),
    (@quality,    'React Testing Library',                4),
    (@quality,    'Unit Testing',                         5),
    (@quality,    'Integration Testing',                  6),
    (@quality,    'Code Review',                          7),
    (@quality,    'ESLint',                               8),

    -- Development & Delivery
    (@delivery,   'Git',                                  1),
    (@delivery,   'GitHub',                               2),
    (@delivery,   'GitLab',                               3),
    (@delivery,   'CI/CD',                                4),
    (@delivery,   'GitHub Actions',                       5),
    (@delivery,   'npm',                                  6),
    (@delivery,   'Docker',                               7),
    (@delivery,   'Browser DevTools',                     8),
    (@delivery,   'WebStorm',                             9),
    (@delivery,   'VS Code',                             10),

    -- AI-Assisted Engineering
    (@ai,         'GitHub Copilot',                       1),
    (@ai,         'Claude Code',                          2),
    (@ai,         'ChatGPT / OpenAI Codex',               3),
    (@ai,         'Ollama',                               4),
    (@ai,         'Local LLM Workflows',                  5),
    (@ai,         'AI-assisted Refactoring',              6),
    (@ai,         'AI-assisted Code Review',              7),

    -- UI / UX & Visual Design
    (@design,     'UI / UX Design',                       1),
    (@design,     'Interface Design',                     2),
    (@design,     'Visual Hierarchy',                     3),
    (@design,     'Interaction Design',                   4),
    (@design,     'Prototyping',                          5),
    (@design,     'Adobe XD',                             6),
    (@design,     'Adobe Photoshop',                      7),
    (@design,     'Adobe Illustrator',                    8),

    -- Additional Development
    (@additional, 'Python',                               1),
    (@additional, 'PHP',                                  2),
    (@additional, 'Java',                                 3),
    (@additional, 'C++',                                  4),
    (@additional, 'Flutter',                              5),
    (@additional, 'SharePoint',                           6),
    (@additional, 'SPFx',                                 7),

    -- Machine Learning & Data
    (@ml,         'PyTorch',                              1),
    (@ml,         'TensorFlow',                           2),
    (@ml,         'Apache Spark',                         3),
    (@ml,         'Hadoop',                               4),

    -- 3D & Spatial Design
    (@three_d,    'Autodesk Maya',                        1),
    (@three_d,    'Blender',                              2),
    (@three_d,    'ZBrush',                               3),
    (@three_d,    'AutoCAD',                              4),

    -- Multimedia
    (@multimedia, 'Adobe Premiere Pro',                   1),
    (@multimedia, 'Adobe After Effects',                  2),
    (@multimedia, 'Adobe Audition',                       3),
    (@multimedia, 'Steinberg Cubase',                     4),

    -- Platforms
    (@platforms,  'Windows',                              1),
    (@platforms,  'macOS',                                2);

COMMIT;

-- Check (run after the file): one line per category, skills joined like the page shows them
-- SELECT c.sort_order, c.name, COUNT(s.id) AS skills,
--        GROUP_CONCAT(s.name ORDER BY s.sort_order SEPARATOR ' • ') AS shown_as
-- FROM skill_categories c
-- LEFT JOIN skills s ON s.skill_category_id = c.id
-- GROUP BY c.id
-- ORDER BY c.sort_order;
