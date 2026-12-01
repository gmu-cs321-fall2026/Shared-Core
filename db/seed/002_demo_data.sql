-- 002_demo_data.sql
-- Extra TEST data for demos. All people are fictional.
-- Every demo account's password is: ChangeMe123!
-- Safe to run more than once: rows that already exist are skipped.
--
-- Load into a running database (from the repo root):
--   docker compose exec -T db psql -U sharedcore -d careerlaunch < db/seed/002_demo_data.sql

-- ---------- Accounts ----------
INSERT INTO users (id, email, password_hash, first_name, last_name, role, status) VALUES
  -- Students
  ('00000000-0000-0000-0000-000000000011', 'mlopez@gmu.edu',        crypt('ChangeMe123!', gen_salt('bf', 10)), 'Maria',  'Lopez',       'student', 'active'),
  ('00000000-0000-0000-0000-000000000012', 'awashington@gmu.edu',   crypt('ChangeMe123!', gen_salt('bf', 10)), 'Andre',  'Washington',  'student', 'active'),
  ('00000000-0000-0000-0000-000000000013', 'pnguyen@gmu.edu',       crypt('ChangeMe123!', gen_salt('bf', 10)), 'Phuong', 'Nguyen',      'student', 'active'),
  ('00000000-0000-0000-0000-000000000014', 'rpatel@gmu.edu',        crypt('ChangeMe123!', gen_salt('bf', 10)), 'Rohan',  'Patel',       'student', 'active'),
  ('00000000-0000-0000-0000-000000000015', 'koduya@gmu.edu',        crypt('ChangeMe123!', gen_salt('bf', 10)), 'Kemi',   'Oduya',       'student', 'active'),
  ('00000000-0000-0000-0000-000000000016', 'tchen@gmu.edu',         crypt('ChangeMe123!', gen_salt('bf', 10)), 'Tyler',  'Chen',        'student', 'suspended'),
  -- Graduate student who also mentors
  ('00000000-0000-0000-0000-000000000017', 'sbrooks@gmu.edu',       crypt('ChangeMe123!', gen_salt('bf', 10)), 'Sam',    'Brooks',      'student', 'active'),
  -- Mentors (alumni and industry)
  ('00000000-0000-0000-0000-000000000018', 'dkim.alum@example.com',    crypt('ChangeMe123!', gen_salt('bf', 10)), 'Daniel', 'Kim',         'mentor', 'active'),
  ('00000000-0000-0000-0000-000000000019', 'lmartinez.alum@example.com', crypt('ChangeMe123!', gen_salt('bf', 10)), 'Laura', 'Martinez',   'mentor', 'active'),
  ('00000000-0000-0000-0000-000000000020', 'jharris@example.com',      crypt('ChangeMe123!', gen_salt('bf', 10)), 'Jordan', 'Harris',      'mentor', 'active'),
  -- Career Services staff
  ('00000000-0000-0000-0000-000000000021', 'coach.rivera@gmu.edu',   crypt('ChangeMe123!', gen_salt('bf', 10)), 'Elena',  'Rivera',      'career', 'active')
ON CONFLICT (id) DO NOTHING;

-- ---------- Profiles ----------
INSERT INTO profiles (user_id, full_name, grad_year, major, employer, job_title, extensions) VALUES
  ('00000000-0000-0000-0000-000000000011', 'Maria Lopez',        2027, 'Computer Science',              NULL, NULL,
     '{"tracker": {"target_roles": ["software engineering intern"]}, "mentor_matching": {"target_industries": ["tech"]}}'),
  ('00000000-0000-0000-0000-000000000012', 'Andre Washington',   2026, 'Information Systems',           NULL, NULL,
     '{"tracker": {"target_roles": ["business analyst"]}, "mentor_matching": {"target_industries": ["consulting"]}}'),
  ('00000000-0000-0000-0000-000000000013', 'Phuong Nguyen',      2028, 'Cyber Security Engineering',    NULL, NULL,
     '{"tracker": {"target_roles": ["security analyst intern"]}, "mentor_matching": {"target_industries": ["government", "tech"]}}'),
  ('00000000-0000-0000-0000-000000000014', 'Rohan Patel',        2027, 'Finance',                       NULL, NULL,
     '{"tracker": {"target_roles": ["financial analyst intern"]}, "mentor_matching": {"target_industries": ["finance"]}}'),
  ('00000000-0000-0000-0000-000000000015', 'Kemi Oduya',         2026, 'Data Analytics Engineering',    NULL, NULL,
     '{"tracker": {"target_roles": ["data analyst"]}, "mentor_matching": {"target_industries": ["tech", "finance"]}}'),
  ('00000000-0000-0000-0000-000000000016', 'Tyler Chen',         2027, 'Computer Science',              NULL, NULL, '{}'),
  ('00000000-0000-0000-0000-000000000017', 'Sam Brooks',         2026, 'Computer Science (MS)',         NULL, NULL,
     '{"mentor_matching": {"industries": ["tech"], "guidance_areas": ["mock interviews", "resume review"]}}'),
  ('00000000-0000-0000-0000-000000000018', 'Daniel Kim',         2015, 'Computer Science',              'Northrop Grumman', 'Software Engineer',
     '{"mentor_matching": {"industries": ["government", "tech"], "guidance_areas": ["technical interviews"]}}'),
  ('00000000-0000-0000-0000-000000000019', 'Laura Martinez',     2012, 'Finance',                       'Freddie Mac', 'Senior Risk Analyst',
     '{"mentor_matching": {"industries": ["finance"], "guidance_areas": ["negotiation coaching", "resume review"]}}'),
  ('00000000-0000-0000-0000-000000000020', 'Jordan Harris',      NULL, NULL,                            'Booz Allen Hamilton', 'Consultant',
     '{"mentor_matching": {"industries": ["consulting", "government"], "guidance_areas": ["general career advice"]}}'),
  ('00000000-0000-0000-0000-000000000021', 'Coach Elena Rivera', NULL, NULL,                            NULL, NULL, '{}')
ON CONFLICT (user_id) DO NOTHING;

-- ---------- Notifications (for Jane Doe, the seed student) ----------
INSERT INTO notifications (id, user_id, type, message, link, is_read, created_at, subject) VALUES
  ('00000000-0000-0000-0000-000000000101', '00000000-0000-0000-0000-000000000003', 'interview_reminder',
     'Your interview with Capital One is in 2 days.', '/applications', false, now() - interval '1 hour', 'Interview Reminder'),
  ('00000000-0000-0000-0000-000000000102', '00000000-0000-0000-0000-000000000003', 'event_reminder',
     'Fall Career Fair starts tomorrow at 10:00 in the Johnson Center.', '/events', false, now() - interval '5 hours', 'Fall Career Fair Tomorrow'),
  ('00000000-0000-0000-0000-000000000103', '00000000-0000-0000-0000-000000000003', 'mentor_connection_accepted',
     'Laura Martinez accepted your mentor request.', '/connections', true, now() - interval '2 days', 'Laura Martinez Replied'),
  ('00000000-0000-0000-0000-000000000104', '00000000-0000-0000-0000-000000000003', 'forum_reply',
     'Someone replied to your post "Capital One tech interview?"', '/posts', true, now() - interval '3 days', 'Forum Reply')
ON CONFLICT (id) DO NOTHING;
