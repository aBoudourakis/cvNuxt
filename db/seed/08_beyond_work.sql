-- 08_beyond_work.sql
-- Seed: the Beyond Work page (sections, subsections and items).
-- Source: cv/src/pages/BeyondWork/values.ts (+ the "Interests & Activities" heading
-- from BeyondWork.tsx).
-- Requires migration 002_beyond_work_subsections.sql (parent_id).
-- Re-runnable: deleting the sections also deletes subsections and items (CASCADE).
--
-- Mapping from values.ts:
--   intro                          -> section 'intro' (title = heading, description = paragraph)
--   musicWorksSection + musicWorks -> section 'music' + music_track items
--       id -> slug, type -> subtitle, file -> media_url, instruments -> tags (JSON array)
--   artWorkSection + subsections   -> section 'art' with subsections 'art-physical', 'art-digital'
--       artwork items: file -> media_url, width/height -> media_width/media_height
--   interestsActivities            -> section 'interests' + interest items
--       name -> title, more -> details (JSON array of {title, description})
--   workingTraitsSection + traits  -> section 'working-traits' + trait items
--   `more` text on a section       -> more_text (InfoPopover)
--
-- creativeInterests is exported in values.ts but not rendered on the page, so it is left out.
-- JSON is built with JSON_ARRAY / JSON_OBJECT, so MariaDB handles quoting and escaping.

START TRANSACTION;

DELETE FROM beyond_work_sections;

-- ---------------------------------------------------------------------------
-- Top-level sections (page order)
-- ---------------------------------------------------------------------------
INSERT INTO beyond_work_sections (slug, title, description, more_text, sort_order) VALUES
    ('intro', 'Beyond Work',
     'A little more about the interests, disciplines and experiences that influence how I think, create and work.',
     NULL, 1),

    ('music', 'Music & Composition',
     'A selection of short excerpts from original musical work.',
     'None of the music featured here is AI-generated — every track was composed, performed, mixed and orchestrated by me, years before generative AI became part of modern creative workflows. The one exception concerns originality, not this AI notice: the Devil May Cry intro guitar cover is my performance of an existing arrangement by Rangran rather than an original composition of mine.',
     2),

    ('art', 'Art & Design',
     'A selection of original visual art work and graphic design.',
     'The visual artwork featured here is a small selection of my original creative work produced over the years, spanning drawing, painting, 3D design and graphic design. Created using a variety of traditional and digital techniques, these pieces reflect my personal style, experimentation and interest in visual composition, storytelling and creative expression.',
     3),

    ('interests', 'Interests & Activities', NULL, NULL, 4),

    ('working-traits', 'And Somehow, Back to Work',
     'My interests and experiences beyond work, together with years of professional practice and continuous learning, have gradually shaped the way I think, create, collaborate and approach my work.',
     NULL, 5);

SET @art := (SELECT id FROM beyond_work_sections WHERE slug = 'art');

-- ---------------------------------------------------------------------------
-- Subsections of Art & Design (sort_order counts within the parent)
-- ---------------------------------------------------------------------------
INSERT INTO beyond_work_sections (parent_id, slug, title, description, sort_order) VALUES
    (@art, 'art-physical', 'Physical', 'A selection of Physical design work.',          1),
    (@art, 'art-digital',  'Digital',  'A selection of original Digital design work.', 2);

-- ---------------------------------------------------------------------------
-- Look up the section ids that own items
-- ---------------------------------------------------------------------------
SET @music        := (SELECT id FROM beyond_work_sections WHERE slug = 'music');
SET @art_physical := (SELECT id FROM beyond_work_sections WHERE slug = 'art-physical');
SET @art_digital  := (SELECT id FROM beyond_work_sections WHERE slug = 'art-digital');
SET @interests    := (SELECT id FROM beyond_work_sections WHERE slug = 'interests');
SET @traits       := (SELECT id FROM beyond_work_sections WHERE slug = 'working-traits');

-- ---------------------------------------------------------------------------
-- Music tracks
-- ---------------------------------------------------------------------------
INSERT INTO beyond_work_items
    (beyond_work_section_id, slug, kind, title, subtitle, description, media_url, tags, sort_order)
VALUES
    (@music, 'snowglobe',  'music_track', 'Snowglobe',        'Composition',
     'A heavy metal composition.', '/audio/Snowglobe_demo.mp3',
     JSON_ARRAY('Electric Guitars', 'Bass Guitar', 'Drums'), 1),

    (@music, 'snowglobe2', 'music_track', 'Snowglobe Part 2', 'Composition',
     'A heavy metal composition.', '/audio/Snowglobe_demo_pt2.mp3',
     JSON_ARRAY('Electric Guitars', 'Bass Guitar', 'Drums'), 2),

    (@music, 'avalanche',  'music_track', 'Avalanche',        'Composition',
     'A heavy metal composition.', '/audio/Avalanche_demo.mp3',
     JSON_ARRAY('Electric Guitars', 'Bass Guitar', 'Drums'), 3),

    (@music, 'dmc-cover',  'music_track', 'DMC anime intro gut guitar cover', 'Cover',
     'A guitar cover of the Devil May Cry anime intro by Rangran.', '/audio/DMC_demo.mp3',
     JSON_ARRAY('Classical Guitars'), 4);

-- ---------------------------------------------------------------------------
-- Artwork (thumbnail size stored so the page can reserve space before loading)
-- ---------------------------------------------------------------------------
INSERT INTO beyond_work_items
    (beyond_work_section_id, slug, kind, title, media_url, media_width, media_height, sort_order)
VALUES
    (@art_physical, 'paintings-01', 'artwork', 'Acrylics and pencil on canvas', '/art/paintings/paintings_01.webp',  963, 431, 1),
    (@art_physical, 'paintings-02', 'artwork', 'Oil and pencil on canvas',      '/art/paintings/paintings_02.webp',  998, 493, 2),
    (@art_physical, 'paintings-03', 'artwork', 'Acrylics and pencil on canvas', '/art/paintings/paintings_03.webp',  971, 344, 3),
    (@art_physical, 'paintings-04', 'artwork', 'Acrylics and pencil on canvas', '/art/paintings/paintings_04.webp',  969, 611, 4),

    (@art_digital, 'digital-01', 'artwork', '3D Bell Modelling, Camera Matching, Lighting & CGI Compositing', '/art/digital/digital_01.webp', 1196, 389, 1),
    (@art_digital, 'digital-02', 'artwork', '3D Car Modelling, Camera Matching, Lighting & CGI Compositing',  '/art/digital/digital_02.webp',  943, 671, 2),
    (@art_digital, 'digital-03', 'artwork', 'Photomanipulation & Digital Compositing',                        '/art/digital/digital_03.webp',  831, 601, 3);

-- ---------------------------------------------------------------------------
-- Interests & Activities (details = the info-popover list)
-- ---------------------------------------------------------------------------
INSERT INTO beyond_work_items
    (beyond_work_section_id, slug, kind, title, description, details, sort_order)
VALUES
    (@interests, 'martial-arts', 'interest', 'Martial Arts',
     'Practiced Kung Fu and Tai Chi intensively for approximately 10 years.',
     JSON_ARRAY(
         JSON_OBJECT('title', 'Hapkido',                        'description', '1 year'),
         JSON_OBJECT('title', 'Ying Jow Pai Kung Fu',           'description', '1 year'),
         JSON_OBJECT('title', 'Northern Fist Shaolin Kung Fu',  'description', '4 years'),
         JSON_OBJECT('title', 'Traditional Yang Style Tai Chi', 'description', '2 years'),
         JSON_OBJECT('title', 'Kung Fu To''a',                  'description', '2 years'),
         JSON_OBJECT('title', 'Wu Style Tai Chi',               'description', '1 year')
     ), 1),

    (@interests, 'archery',  'interest', 'Archery',
     'Approximately 2 years of recurve bow training', NULL, 2),

    (@interests, 'kayaking', 'interest', 'Kayaking',
     'An outdoor sport I practiced regularly for some years.', NULL, 3),

    (@interests, 'fishing',  'interest', 'Fishing',
     'A former recreational hobby, mainly early-morning small-boat fishing with rod and net equipment.', NULL, 4);

-- ---------------------------------------------------------------------------
-- Working traits
-- ---------------------------------------------------------------------------
INSERT INTO beyond_work_items
    (beyond_work_section_id, slug, kind, title, description, sort_order)
VALUES
    (@traits, 'creative-analytical', 'trait', 'Creative + Analytical',
     'I naturally combine visual thinking with technical problem-solving, whether working on an interface, software architecture, music or visual art.', 1),

    (@traits, 'attention-to-detail', 'trait', 'Attention to Detail',
     'I tend to notice small inconsistencies in interfaces, interactions and workflows and prefer resolving the underlying cause rather than masking the symptom.', 2),

    (@traits, 'questioning-assumptions', 'trait', 'Questioning Assumptions',
     'I tend to question existing decisions when I believe there may be a clearer, simpler or more effective solution.', 3),

    (@traits, 'ownership', 'trait', 'Ownership',
     'I enjoy being involved from early ideas through implementation and refinement rather than working only on isolated development tasks.', 4),

    (@traits, 'continuous-learning', 'trait', 'Continuous Learning',
     'My interests regularly cross software engineering, UI/UX, AI, design, art and other disciplines, and I tend to learn through building and experimentation.', 5),

    (@traits, 'ai-assisted-human-reviewed', 'trait', 'AI-Assisted, Human-Reviewed',
     'I use AI tools to accelerate development and improve productivity, while maintaining active oversight of the process through continuous review, validation and testing to ensure correctness, maintainability and edge-case coverage.', 6);

COMMIT;

-- Check 1 (run after the file): page outline — sections, subsections and item counts
-- SELECT COALESCE(p.sort_order, s.sort_order) AS section_no,
--        IF(s.parent_id IS NULL, s.title, CONCAT('   └ ', s.title)) AS section,
--        COUNT(i.id) AS items
-- FROM beyond_work_sections s
-- LEFT JOIN beyond_work_sections p ON p.id = s.parent_id
-- LEFT JOIN beyond_work_items i ON i.beyond_work_section_id = s.id
-- GROUP BY s.id
-- ORDER BY section_no, s.parent_id IS NOT NULL, s.sort_order;
--
-- Check 2: reading values out of the JSON columns
-- SELECT title,
--        JSON_LENGTH(tags)  AS instrument_count,
--        JSON_VALUE(tags, '$[0]') AS first_instrument,
--        JSON_LENGTH(details) AS popover_items
-- FROM beyond_work_items
-- WHERE tags IS NOT NULL OR details IS NOT NULL
-- ORDER BY beyond_work_section_id, sort_order;
