-- Query to retrieve tasks for a specific user and column
SELECT * 
FROM tasks 
WHERE user_id = 1 AND status = 'in_progress'
ORDER BY `order` ASC, created_at DESC;

-- Query to count tasks in each column for a specific user
SELECT status, COUNT(*) as task_count
FROM tasks
WHERE user_id = 1
GROUP BY status
ORDER BY 
  CASE status
    WHEN 'backlog' THEN 1
    WHEN 'in_progress' THEN 2
    WHEN 'review' THEN 3
    WHEN 'done' THEN 4
  END;

-- Query to list all tasks with related user/column info using JOINs
SELECT 
    t.id, 
    t.title, 
    t.description, 
    t.status, 
    t.`order`,
    t.created_at,
    t.updated_at,
    u.name as user_name,
    u.email as user_email
FROM tasks t
JOIN users u ON t.user_id = u.id
WHERE u.id = 1
ORDER BY t.status, t.`order` ASC;