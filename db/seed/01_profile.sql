-- 01_profile.sql
-- Seed: profile (header) and contact links.
-- Source: `header` and `contactLinks` in cv/src/components/cv/cvData.ts,
-- checked against the live page at athinodoros.boudourakis.com.
-- Re-runnable: clears its own tables first.

START TRANSACTION;

DELETE FROM contact_links;
DELETE FROM profile;

-- ---------------------------------------------------------------------------
-- Profile (single row, id defaults to 1)
-- ---------------------------------------------------------------------------
INSERT INTO profile (full_name, headline, tagline, summary, location, cv_pdf_url) VALUES (
    'Athinodoros Boudourakis',
    'Front-End Software Engineer',
    'React · Vue.js · Flutter',
    'Front-end engineer with 10+ years building production React and Vue applications across fintech, '
        'shipping and cybersecurity — focused on component architecture, performance, and accessible, '
        'well-designed interfaces.',
    NULL,   -- not shown in the header today
    NULL    -- live site offers two PDFs (compact / detailed); see note in chat
);

-- ---------------------------------------------------------------------------
-- Contact links (same order as the live header)
-- ---------------------------------------------------------------------------
INSERT INTO contact_links (label, url, icon, sort_order, is_published) VALUES
    ('a.boudourakis@gmail.com', 'mailto:a.boudourakis@gmail.com',                               'email',     1, TRUE),
    ('LinkedIn',                'https://www.linkedin.com/in/athinodoros-boudourakis-25498041', 'linkedin',  2, TRUE),
    ('Portfolio',               '/portfolio',                                                   'portfolio', 3, TRUE),
    ('GitHub',                  'https://github.com/aBoudourakis',                              'github',    4, TRUE),
    ('npm',                     'https://www.npmjs.com/~giftofathena',                          'npm',       5, TRUE);

-- Phone is hidden on the live site. Seed files live in Git, so don't commit the
-- real number here; add it through the Admin page later, or uncomment locally:
-- INSERT INTO contact_links (label, url, icon, sort_order, is_published)
-- VALUES ('+357 …', NULL, 'phone', 0, FALSE);

COMMIT;

-- Check (run after the file):
-- SELECT p.full_name, p.headline, c.sort_order, c.icon, c.label, c.url, c.is_published
-- FROM profile p CROSS JOIN contact_links c
-- ORDER BY c.sort_order;
