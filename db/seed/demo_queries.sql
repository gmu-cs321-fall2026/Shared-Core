-- demo_queries.sql
-- SQL to show during the demo. Run one at a time inside psql:
--   docker compose exec db psql -U sharedcore -d careerlaunch

-- 1. How many accounts per role
SELECT u.role, count(*) AS accounts
FROM users u
GROUP BY u.role
ORDER BY accounts DESC;

-- 2. Students: name, major, graduation year, and the roles they want (from the Tracker's extension section)
SELECT p.full_name, p.major, p.grad_year,
       p.extensions -> 'tracker' -> 'target_roles' AS target_roles,
       u.status
FROM users u JOIN profiles p ON p.user_id = u.id
WHERE u.role = 'student'
ORDER BY p.grad_year, p.full_name;

-- 3. Mentor search preview: active mentors in finance (the core of GET /users/search)
SELECT p.full_name, p.employer, p.job_title,
       p.extensions -> 'mentor_matching' -> 'guidance_areas' AS can_help_with
FROM users u JOIN profiles p ON p.user_id = u.id
WHERE u.role = 'mentor'
  AND p.extensions -> 'mentor_matching' -> 'industries' ? 'finance'
  AND u.status = 'active'
ORDER BY p.full_name;

-- 4. Jane's notification inbox, newest first, with unread ones marked
SELECT type, message, CASE WHEN is_read THEN '' ELSE 'NEW' END AS unread, created_at
FROM notifications
WHERE user_id = '00000000-0000-0000-0000-000000000003'
ORDER BY created_at DESC;
