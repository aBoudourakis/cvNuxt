-- 002_beyond_work_subsections.sql
-- Lets a Beyond Work section have subsections (e.g. Art & Design -> Physical, Digital),
-- each with its own title and description.
--
-- A section with parent_id = NULL is a top-level section; otherwise it is a
-- subsection of that parent. Deleting a parent also deletes its subsections,
-- and their items (via the existing CASCADE on beyond_work_items).

ALTER TABLE beyond_work_sections
    ADD COLUMN parent_id INT UNSIGNED NULL AFTER id,
    ADD KEY idx_beyond_work_sections_parent (parent_id, sort_order),
    ADD CONSTRAINT fk_beyond_work_sections_parent
        FOREIGN KEY (parent_id) REFERENCES beyond_work_sections (id) ON DELETE CASCADE;
