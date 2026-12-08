-- seed.sql
-- Safe to run again and again: it empties the tables first and restarts the ids at 1.
TRUNCATE tasks, projects, users RESTART IDENTITY CASCADE;

INSERT INTO users (email, name) VALUES
  ('amina@example.com', 'Amina'),
  ('ben@example.com', 'Ben'),
  ('chloe@example.com', 'Chloe');

-- TODO: insert the 4 projects from the lab sheet (Part 3, step 3).
INSERT INTO projects (owner_id, name) VALUES
  (1, 'Web App'),
  (1, 'Study Plan'),
  (2, 'Lab 9'),
  (2, 'Someday');

-- TODO: insert the 8 tasks from the lab sheet (Part 3, step 5).
INSERT INTO tasks (project_id, title, note, done) VALUES
  (1, 'Set up the repo', NULL, true),
  (1, 'Build the task list', 'Server component', true),
  (1, 'Add the new-task form', 'Use a Server Action', false),
  (1, 'Fix the bugs', NULL, false),
  (2, 'Read Chapter 8', 'Keys and joins', false),
  (2, 'Practise SQL', NULL, false),
  (3, 'Start Postgres in Docker', NULL, true),
  (3, 'Write migrations', 'Three files', false);
