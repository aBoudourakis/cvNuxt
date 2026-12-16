-- 06_certifications.sql
-- Seed: certificates, courses, the award and seminars (one table, told apart by `kind`).
-- Source: `certificates2` and `seminars` in cv/src/components/cv/cvData.ts,
-- checked against the live page at athinodoros.boudourakis.com.
-- Re-runnable: clears its own table first. No child tables.
--
-- Mapping from cvData.ts:
--   subtitle      -> subtitle (verbatim: "Certificate", "Award", "Microsoft Certified", …)
--   issuer        -> issuer   (verbatim, as it reads on the page)
--   organization  -> platform
--   year          -> issue_date = 1 January of that year, date_precision 'year' (default)
--   link          -> credential_url; Udemy links get the missing https:// and their
--                    certificate number (UC-…) is also stored in credential_id
--   kind          -> 'course' for course-completion certificates, 'certification' for
--                    Azure Data Fundamentals, 'award' for Huawei, 'seminar' for seminars
--
-- sort_order follows the page: certificates & awards 1–13 (newest first),
-- seminars 1–2 in their own list under Education.
-- The two /certificates/*.pdf files must be copied to the Nuxt app's public/certificates/.

START TRANSACTION;

DELETE FROM certifications;

-- ---------------------------------------------------------------------------
-- Certificates & Awards section
-- ---------------------------------------------------------------------------
INSERT INTO certifications
    (slug, kind, title, subtitle, issuer, platform, issue_date, credential_id, credential_url, description, sort_order)
VALUES
    ('nuxt-v4-course', 'course',
     'The complete NUXT.JS V4 course.',
     'Certificate', 'Udemy - Coding Revolution', 'Udemy', '2026-01-01',
     'UC-13fa845c-0de7-428a-9d1a-2cd7a1d39072', 'https://ude.my/UC-13fa845c-0de7-428a-9d1a-2cd7a1d39072/',
     NULL, 1),

    ('nodejs-complete-guide', 'course',
     'NodeJS - The Complete Guide (MVC, REST APIs, GraphQL, Deno)',
     'Certificate', 'Udemy - Maximilian Schwarzmüller', 'Udemy', '2026-01-01',
     'UC-569c6da1-afff-411b-a5c4-da317358c365', 'https://ude.my/UC-569c6da1-afff-411b-a5c4-da317358c365/',
     NULL, 2),

    ('nestjs-complete-guide', 'course',
     'NestJS: The Complete Developer''s Guide',
     'Certificate', 'Udemy - Stephen Grider', 'Udemy', '2026-01-01',
     'UC-cb97b621-b414-486d-b267-ac50f70963ff', 'https://ude.my/UC-cb97b621-b414-486d-b267-ac50f70963ff',
     NULL, 3),

    ('ai-agents-workflows', 'course',
     'AI Agents & Workflows - The Practical Guide',
     'Certificate', 'Udemy - Maximilian Schwarzmüller', 'Udemy', '2025-01-01',
     'UC-2d342be5-78a0-4d2b-9046-3b7cf54697ac', 'https://ude.my/UC-2d342be5-78a0-4d2b-9046-3b7cf54697ac',
     NULL, 4),

    ('local-llms-ollama-lmstudio', 'course',
     'Local LLMs via Ollama & LM Studio - The Practical Guide',
     'Certificate', 'Udemy - Maximilian Schwarzmüller', 'Udemy', '2025-01-01',
     'UC-585a9a2c-3bc4-47bc-83f0-5cacb119daf0', 'https://ude.my/UC-585a9a2c-3bc4-47bc-83f0-5cacb119daf0',
     NULL, 5),

    ('huawei-seeds-for-the-future-2024', 'award',
     'Cyprus Seeds for the Future Scholarship 2024',
     'Award', 'Huawei Technologies (Cyprus) Co. Ltd', 'Huawei Technologies (Cyprus) Co. Ltd', '2025-01-01',
     NULL, '/certificates/AthinodorosBoudourakis_Huawei_Award_20250312162504.pdf',
     'Awarded in recognition of outstanding potential, dedication, and commitment to excellence', 6),

    ('flutter-dart-complete-guide', 'course',
     'Flutter & Dart - The Complete Guide',
     'Certificate', 'Academind by Udemy - Maximilian Schwarzmüller', 'Udemy', '2023-01-01',
     'UC-59c3d1d4-10f9-46ad-a6de-bb4ebdb4d63a', 'https://ude.my/UC-59c3d1d4-10f9-46ad-a6de-bb4ebdb4d63a',
     NULL, 7),

    ('remix-practical-guide', 'course',
     'Remix.js - The Practical Guide',
     'Certificate', 'Academind by Udemy - Maximilian Schwarzmüller', 'Udemy', '2023-01-01',
     'UC-86591a0b-376d-46fc-82b0-08fbb2c8d285', 'https://ude.my/UC-86591a0b-376d-46fc-82b0-08fbb2c8d285',
     NULL, 8),

    ('microsoft-ai-900t00', 'course',
     'AI-900T00 - Microsoft Azure AI Fundamentals',
     'Microsoft Certificate of Achievement', 'George Lialiaris', 'Microsoft', '2022-01-01',
     NULL, '/certificates/AthinodorosBoudourakisAI-900T00.pdf',
     'Successfully completed the Microsoft Official Course. Course duration: 1 day', 9),

    ('nextjs-react-complete-guide', 'course',
     'Next.js & React - The Complete Guide (incl. Two Paths!)',
     'Certificate', 'Udemy - Maximilian Schwarzmüller', 'Udemy', '2022-01-01',
     'UC-94a13e25-f8ec-4982-b719-ba97ccb32e12', 'https://ude.my/UC-94a13e25-f8ec-4982-b719-ba97ccb32e12',
     NULL, 10),

    ('microsoft-azure-data-fundamentals', 'certification',
     'Azure Data Fundamentals',
     'Microsoft Certified', 'Satya Nadella', 'Microsoft', '2022-01-01',
     NULL, 'https://www.certiport.com/portal/Pages/PrintTranscriptInfo.aspx?action=Cert&id=456&cvid=8604R9cIWbvURhlkTAKoew==',
     'Successfully completed the requirements of Azure Data Fundamentals', 11),

    ('vue2-complete-guide', 'course',
     'Vue JS 2 - The Complete Guide (incl. Vue Router & Vuex)',
     'Certificate', 'Udemy - Maximilian Schwarzmüller', 'Udemy', '2020-01-01',
     'UC-bf3b87a1-6faf-4821-aa30-8d0baebea7b0', 'https://ude.my/UC-bf3b87a1-6faf-4821-aa30-8d0baebea7b0',
     NULL, 12),

    ('react-complete-guide', 'course',
     'React - The Complete Guide (incl Hooks, React Router, Redux)',
     'Certificate', 'Academind by Udemy - Maximilian Schwarzmüller', 'Udemy', '2020-01-01',
     'UC-1717b593-efd9-4293-8113-b846869f9923', 'https://ude.my/UC-1717b593-efd9-4293-8113-b846869f9923',
     NULL, 13);

-- ---------------------------------------------------------------------------
-- Seminars (shown under Education on the page)
-- ---------------------------------------------------------------------------
INSERT INTO certifications
    (slug, kind, title, subtitle, issuer, platform, issue_date, credential_id, credential_url, description, sort_order)
VALUES
    ('seminar-growth-hacking', 'seminar',
     'Seminar in "Growth Hacking"',
     NULL, NULL, NULL, '2018-01-01',
     NULL, NULL,
     'Panis Pieri, Growth Hacker & Digital Marketing Expert (20+ years experience)', 1),

    ('seminar-ux-research-google', 'seminar',
     'Seminar in "UX Research at Google"',
     NULL, NULL, NULL, '2017-01-01',
     NULL, NULL,
     'Katie Tzanidou, User Experience (UX) Research Manager at Google UK', 2);

COMMIT;

-- Check 1 (run after the file): the Certificates & Awards section in page order
-- SELECT sort_order, YEAR(issue_date) AS year, title, subtitle, description, issuer, platform, credential_url
-- FROM certifications
-- WHERE kind <> 'seminar'
-- ORDER BY sort_order;
--
-- Check 2: the Seminars list
-- SELECT YEAR(issue_date) AS year, title, description
-- FROM certifications
-- WHERE kind = 'seminar'
-- ORDER BY sort_order;
