-- queries.sql
-- Write each query under its question. End every query with a semicolon.
-- Run the file with the command in the lab sheet (Part 4), or paste one query at a time into psql.

-- Q1 [Easy] Show every column of every task.
SELECT * FROM tasks;

-- Q2 [Easy] Show the titles of tasks that are not done.
SELECT title FROM tasks WHERE done = false;

-- Q3 [Easy] Show title and done for all tasks, sorted by title A to Z.
SELECT title, done FROM tasks ORDER BY title;

-- Q4 [Easy] Count how many tasks are done.
SELECT COUNT(*) FROM tasks WHERE done = true;

-- Q5 [Intermediate] Show each task title with the name of its project (call the column project).
SELECT t.title, p.name AS project FROM tasks t JOIN projects p ON p.id = t.project_id ORDER BY project, t.title;

-- Q6 [Intermediate] Show title, project name and owner name for tasks that are not done, sorted by owner then title.
SELECT t.title, p.name AS project, u.name AS owner FROM tasks t JOIN projects p ON p.id = t.project_id JOIN users u ON p.owner_id = u.id WHERE t.done = false ORDER BY owner, t.title;

-- Q7 [Intermediate] Show every project name with its number of tasks (task_count). Projects with no tasks must show 0.
SELECT p.name, COUNT(t.id) AS task_count FROM projects p LEFT JOIN tasks t ON t.project_id = p.id GROUP BY p.id, p.name ORDER BY p.name;

-- Q8 [Intermediate] Show the names of users who own no projects.
SELECT u.name FROM users u LEFT JOIN projects p ON p.owner_id = u.id WHERE p.id IS NULL;

-- Q9 [Intermediate] For each owner, count their tasks that are not done (open_tasks).
SELECT u.name, COUNT(t.id) AS open_tasks FROM users u JOIN projects p ON p.owner_id = u.id JOIN tasks t ON t.project_id = p.id WHERE t.done = false GROUP BY u.name ORDER BY u.name;

-- Q10 [Easy] Mark the task 'Fix the bugs' as done, then show all tasks that are done.
UPDATE tasks SET done = true WHERE title = 'Fix the bugs';
SELECT title FROM tasks WHERE done = true ORDER BY title;
