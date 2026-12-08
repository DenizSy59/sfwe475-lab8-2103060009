-- seed.sql
-- Safe to run again and again: it empties the tables first and restarts the ids at 1.
TRUNCATE tasks, projects, users RESTART IDENTITY CASCADE;

INSERT INTO users (email, name) VALUES
  ('amina@example.com', 'Amina'),
  ('ben@example.com', 'Ben'),
  ('chloe@example.com', 'Chloe');

-- TODO: insert the 4 projects from the lab sheet (Part 3, step 3).

-- TODO: insert the 8 tasks from the lab sheet (Part 3, step 5).
