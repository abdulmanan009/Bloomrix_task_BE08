-- ============================================================================
-- Task BE08: SQL Queries, Joins, and Database Operations
-- Run AFTER schema.sql against school_management_db.
-- Covers all 16 assignment requirements plus DDL, filtering, joins,
-- aggregates, transactions, subqueries, and EXPLAIN index comparison.
-- ============================================================================

USE school_management_db;

-- ============================================================================
-- REQUIREMENT 1: Insert at least 20 students (22 students inserted;
-- STD-2026-020 & STD-2026-021 are intentionally unenrolled for Requirement 11,
-- and STD-2026-022 is a dedicated test student for Requirement 13).
-- ============================================================================
INSERT INTO students (
    roll_number, first_name, last_name, email, phone, date_of_birth, gender, address, is_active
) VALUES
    ('STD-2026-001', 'Abdul',   'Manan',    'abdul.manan@student.bloomrix.edu',    '+92-321-5550101', '2003-05-14', 'male',   'House 12, Model Town, Lahore', 1),
    ('STD-2026-002', 'Fatima',  'Noor',     'fatima.noor@student.bloomrix.edu',    '+92-322-5550102', '2004-02-20', 'female', 'Apt 4B, Gulberg III, Lahore', 1),
    ('STD-2026-003', 'Hamza',   'Raza',     'hamza.raza@student.bloomrix.edu',     NULL,              '2002-11-08', 'male',   'Street 7, Sector F-10, Islamabad', 1),
    ('STD-2026-004', 'Zainab',  'Ali',      'zainab.ali@student.bloomrix.edu',     '+92-345-5550104', '2003-09-30', 'female', 'Plot 19, Clifton Block 5, Karachi', 1),
    ('STD-2026-005', 'Usman',   'Farooq',   'usman.farooq@student.bloomrix.edu',   '+92-312-5550105', '2004-07-19', 'male',   NULL, 1),
    ('STD-2026-006', 'Ayesha',  'Siddiqui', 'ayesha.siddiqui@student.bloomrix.edu','+92-300-5550106', '2003-01-25', 'female', 'Johar Town Block G, Lahore', 1),
    ('STD-2026-007', 'Omar',    'Khan',     'omar.khan@student.bloomrix.edu',      '+92-301-5550107', '2002-08-12', 'male',   'University Town, Peshawar', 1),
    ('STD-2026-008', 'Hira',    'Malik',    'hira.malik@student.bloomrix.edu',     '+92-302-5550108', '2004-04-03', 'female', 'Satellite Town, Rawalpindi', 1),
    ('STD-2026-009', 'Saad',    'Tariq',    'saad.tariq@student.bloomrix.edu',     NULL,              '2003-12-17', 'male',   'DHA Phase 5, Lahore', 1),
    ('STD-2026-010', 'Maryam',  'Aslam',    'maryam.aslam@student.bloomrix.edu',   '+92-304-5550110', '2004-06-29', 'female', 'Peoples Colony, Faisalabad', 1),
    ('STD-2026-011', 'Daniyal', 'Ahmed',    'daniyal.ahmed@student.bloomrix.edu',  '+92-305-5550111', '2003-03-11', 'male',   'Gulshan-e-Iqbal, Karachi', 1),
    ('STD-2026-012', 'Sana',    'Javed',    'sana.javed@student.bloomrix.edu',     '+92-306-5550112', '2002-10-05', 'female', 'Cantt Area, Multan', 1),
    ('STD-2026-013', 'Hassan',  'Nawaz',    'hassan.nawaz@student.bloomrix.edu',   NULL,              '2003-07-22', 'male',   'Bahria Town Phase 4, Islamabad', 1),
    ('STD-2026-014', 'Nimra',   'Sheikh',   'nimra.sheikh@student.bloomrix.edu',   '+92-308-5550114', '2004-01-14', 'female', 'Wapda Town, Lahore', 1),
    ('STD-2026-015', 'Talha',   'Qureshi',  'talha.qureshi@student.bloomrix.edu',  '+92-309-5550115', '2003-04-18', 'male',   'Latifabad Unit 7, Hyderabad', 1),
    ('STD-2026-016', 'Iqra',    'Bibi',     'iqra.bibi@student.bloomrix.edu',      '+92-310-5550116', '2004-08-09', 'female', 'Jinnah Road, Quetta', 1),
    ('STD-2026-017', 'Zeeshan', 'Haider',   'zeeshan.haider@student.bloomrix.edu', '+92-311-5550117', '2002-12-01', 'male',   'Model Colony, Sialkot', 1),
    ('STD-2026-018', 'Laiba',   'Imran',    'laiba.imran@student.bloomrix.edu',    NULL,              '2003-11-27', 'female', NULL, 1),
    ('STD-2026-019', 'Moiz',    'Ashraf',   'moiz.ashraf@student.bloomrix.edu',    '+92-313-5550119', '2004-05-06', 'male',   'Askari 11, Lahore', 1),
    ('STD-2026-020', 'Areeba',  'Saleem',   'areeba.saleem@student.bloomrix.edu',  '+92-314-5550120', '2003-08-15', 'female', 'Sector G-11, Islamabad', 1),
    ('STD-2026-021', 'Kamran',  'Akmal',    'kamran.akmal@student.bloomrix.edu',   '+92-315-5550121', '2002-09-21', 'male',   'Shadman Town, Lahore', 1),
    ('STD-2026-022', 'Test',    'Student',  'test.student@student.bloomrix.edu',   NULL,              '2005-01-01', 'other',  'Temporary Test Record', 0);

-- ============================================================================
-- REQUIREMENT 2: Insert teachers and courses (plus scheduled classes)
-- ============================================================================
INSERT INTO teachers (
    employee_code, first_name, last_name, email, phone, specialization, bio, hire_date, salary, is_active
) VALUES
    ('TCH-101', 'Amina', 'Khalid',   'amina.khalid@bloomrix.edu',   '+92-300-1112233', 'Database Systems',     'Senior instructor specializing in MySQL, normalization, and query tuning.', '2021-08-15', 95000.00, 1),
    ('TCH-102', 'Bilal', 'Siddiqui', 'bilal.siddiqui@bloomrix.edu', '+92-301-2223344', 'PHP & Laravel',        'Backend engineer teaching OOP PHP, APIs, and Laravel architecture.',          '2022-01-10', 88000.00, 1),
    ('TCH-103', 'Sara',  'Mehmood',  'sara.mehmood@bloomrix.edu',   NULL,              'Discrete Mathematics', 'Focuses on logic, set theory, relations, and graph algorithms.',              '2020-03-01', 92000.00, 1),
    ('TCH-104', 'Tariq', 'Javed',    'tariq.javed@bloomrix.edu',    '+92-333-4445566', 'Frontend Engineering', 'Modern HTML5, CSS3, JavaScript, and responsive web design.',                  '2023-09-01', 80000.00, 1),
    ('TCH-105', 'Nadia', 'Hussain',  'nadia.hussain@bloomrix.edu',  '+92-334-5556677', 'Cloud & DevOps',       'Linux administration, Docker containers, and CI/CD pipelines.',               '2024-02-12', 90000.00, 1);

INSERT INTO courses (
    course_code, title, description, credit_hours, tuition_fee, is_active
) VALUES
    ('CS-101',   'Database Fundamentals & MySQL', 'Relational modeling, normalization (1NF-3NF), SQL joins, and indexing.', 4, 450.00, 1),
    ('CS-202',   'Backend Development with PHP',  'OOP PHP, PDO, security, REST APIs, and MVC design patterns.',            3, 400.00, 1),
    ('MATH-105', 'Discrete Mathematics',          'Propositional logic, sets, functions, and graph theory.',                 3, 350.00, 1),
    ('WEB-110',  'Modern Web Foundations',        'Semantic HTML5, CSS Grid/Flexbox, and JavaScript DOM.',                   3, 380.00, 1),
    ('DEV-301',  'Cloud & DevOps Essentials',     'Containers, Linux server workflows, and automated deployments.',          3, 480.00, 1);

-- Scheduled class sections linking courses and teachers
INSERT INTO classes (
    course_id, teacher_id, section_name, academic_term, room_number, schedule_time, max_capacity, is_active
) VALUES
    (1, 1, 'Section A', 'Fall 2026', 'Lab-201',  'Mon/Wed 09:00-10:30', 30, 1),
    (1, 1, 'Section B', 'Fall 2026', 'Lab-202',  'Tue/Thu 11:00-12:30', 25, 1),
    (2, 2, 'Section A', 'Fall 2026', 'Room-104', 'Mon/Wed 14:00-15:30', 35, 1),
    (3, 3, 'Section A', 'Fall 2026', 'Hall-301', 'Tue/Thu 09:00-10:30', 40, 1),
    (4, 4, 'Section A', 'Fall 2026', 'Lab-105',  'Fri 10:00-13:00',     30, 1),
    (5, 5, 'Section A', 'Fall 2026', 'Lab-205',  'Sat 10:00-13:00',     25, 1);

-- ============================================================================
-- REQUIREMENT 3: Enroll students in different courses
-- (CS-101 has 9 distinct students, CS-202 has 7, MATH-105 has 4, WEB-110 has 3,
--  DEV-301 has 0 students so LEFT/RIGHT JOIN & HAVING > 5 show clear results)
-- ============================================================================
INSERT INTO enrollments (
    student_id, class_id, enrolled_at, status, final_grade
) VALUES
    -- CS-101 Section A (class_id = 1): 5 students
    (1,  1, '2026-09-01 09:10:00', 'active',    89.50),
    (2,  1, '2026-09-01 09:15:00', 'active',    94.00),
    (3,  1, '2026-09-01 09:20:00', 'active',    78.25),
    (4,  1, '2026-09-01 09:25:00', 'completed', 91.00),
    (5,  1, '2026-09-01 09:30:00', 'active',    82.00),
    -- CS-101 Section B (class_id = 2): 4 more students (total 9 in CS-101)
    (6,  2, '2026-09-01 10:00:00', 'active',    88.00),
    (7,  2, '2026-09-01 10:05:00', 'active',    75.50),
    (8,  2, '2026-09-01 10:10:00', 'completed', 95.50),
    (9,  2, '2026-09-01 10:15:00', 'active',    80.00),
    -- CS-202 Section A (class_id = 3): 7 students
    (1,  3, '2026-09-02 09:00:00', 'active',    90.00),
    (2,  3, '2026-09-02 09:05:00', 'active',    86.50),
    (10, 3, '2026-09-02 09:10:00', 'active',    91.25),
    (11, 3, '2026-09-02 09:15:00', 'active',    74.00),
    (12, 3, '2026-09-02 09:20:00', 'completed', 89.75),
    (13, 3, '2026-09-02 09:25:00', 'dropped',   NULL),
    (14, 3, '2026-09-02 09:30:00', 'active',    84.50),
    -- MATH-105 Section A (class_id = 4): 4 students
    (1,  4, '2026-09-03 11:00:00', 'completed', 92.50),
    (4,  4, '2026-09-03 11:05:00', 'completed', 88.00),
    (15, 4, '2026-09-03 11:10:00', 'active',    79.00),
    (16, 4, '2026-09-03 11:15:00', 'active',    85.00),
    -- WEB-110 Section A (class_id = 5): 3 students
    (17, 5, '2026-09-04 12:00:00', 'active',    87.00),
    (18, 5, '2026-09-04 12:05:00', 'active',    93.00),
    (19, 5, '2026-09-04 12:10:00', 'active',    76.50);

-- Seed attendance records (used by Requirement 10 & 15)
INSERT INTO student_attendance (
    student_id, class_id, attendance_date, status, remarks
) VALUES
    (1,  1, '2026-09-07', 'present', NULL),
    (1,  1, '2026-09-09', 'present', NULL),
    (1,  1, '2026-09-14', 'late',    'Arrived 5 minutes late'),
    (2,  1, '2026-09-07', 'present', NULL),
    (2,  1, '2026-09-09', 'present', NULL),
    (2,  1, '2026-09-14', 'present', NULL),
    (3,  1, '2026-09-07', 'absent',  'Sick leave'),
    (3,  1, '2026-09-09', 'present', NULL),
    (3,  1, '2026-09-14', 'absent',  NULL),
    (4,  1, '2026-09-07', 'present', NULL),
    (4,  1, '2026-09-09', 'excused', 'Academic competition'),
    (5,  1, '2026-09-07', 'present', NULL),
    (5,  1, '2026-09-09', 'absent',  NULL),
    (6,  2, '2026-09-08', 'present', NULL),
    (6,  2, '2026-09-10', 'present', NULL),
    (7,  2, '2026-09-08', 'late',    'Traffic delay'),
    (7,  2, '2026-09-10', 'absent',  NULL),
    (8,  2, '2026-09-08', 'present', NULL),
    (8,  2, '2026-09-10', 'present', NULL),
    (10, 3, '2026-09-07', 'present', NULL),
    (10, 3, '2026-09-09', 'present', NULL),
    (11, 3, '2026-09-07', 'absent',  NULL),
    (11, 3, '2026-09-09', 'present', NULL),
    (17, 5, '2026-09-11', 'present', NULL),
    (18, 5, '2026-09-11', 'present', NULL),
    (19, 5, '2026-09-11', 'absent',  'Family event');

-- ============================================================================
-- REQUIREMENT 4: Display all students (with sorting & limiting)
-- ============================================================================
SELECT
    id,
    roll_number,
    first_name,
    last_name,
    email,
    phone,
    date_of_birth,
    gender,
    is_active
FROM students
ORDER BY id ASC;

-- Pagination example using LIMIT / OFFSET
SELECT
    id,
    roll_number,
    CONCAT(first_name, ' ', last_name) AS full_name,
    email
FROM students
ORDER BY last_name ASC, first_name ASC
LIMIT 10 OFFSET 0;

-- ============================================================================
-- REQUIREMENT 5: Search students by name and email
-- (Demonstrates WHERE, AND, OR, LIKE, IN, BETWEEN, IS NULL)
-- ============================================================================
-- 5a. Search by name OR email pattern using LIKE
SELECT
    id,
    roll_number,
    first_name,
    last_name,
    email
FROM students
WHERE (first_name LIKE '%Abdul%' OR last_name LIKE '%Khan%')
  AND email LIKE '%@student.bloomrix.edu';

-- 5b. Additional filtering examples: IN, BETWEEN, and IS NULL
SELECT
    roll_number,
    CONCAT(first_name, ' ', last_name) AS full_name,
    date_of_birth,
    phone,
    gender
FROM students
WHERE gender IN ('male', 'female')
  AND date_of_birth BETWEEN '2003-01-01' AND '2003-12-31'
  AND phone IS NULL;

-- ============================================================================
-- REQUIREMENT 6: Display students enrolled in a specific course (e.g., CS-101)
-- ============================================================================
SELECT
    s.roll_number,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.email,
    c.course_code,
    c.title AS course_title,
    cl.section_name,
    e.status AS enrollment_status,
    e.final_grade
FROM students s
INNER JOIN enrollments e ON s.id = e.student_id
INNER JOIN classes cl ON e.class_id = cl.id
INNER JOIN courses c ON cl.course_id = c.id
WHERE c.course_code = 'CS-101'
ORDER BY cl.section_name, s.roll_number;

-- ============================================================================
-- REQUIREMENT 7: Display students along with their course names using JOIN
-- (Demonstrates INNER JOIN, LEFT JOIN, and RIGHT JOIN)
-- ============================================================================
-- 7a. INNER JOIN: Enrolled students paired with their courses and teachers
SELECT
    s.roll_number,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_code,
    c.title AS course_name,
    cl.section_name,
    CONCAT(t.first_name, ' ', t.last_name) AS teacher_name,
    e.status AS enrollment_status
FROM students s
INNER JOIN enrollments e ON s.id = e.student_id
INNER JOIN classes cl ON e.class_id = cl.id
INNER JOIN courses c ON cl.course_id = c.id
INNER JOIN teachers t ON cl.teacher_id = t.id
ORDER BY s.roll_number, c.course_code;

-- 7b. RIGHT JOIN: Show all courses even if no student is enrolled yet
SELECT
    c.course_code,
    c.title AS course_name,
    cl.section_name,
    s.roll_number,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name
FROM students s
INNER JOIN enrollments e ON s.id = e.student_id
INNER JOIN classes cl ON e.class_id = cl.id
RIGHT JOIN courses c ON cl.course_id = c.id
ORDER BY c.course_code, s.roll_number;

-- ============================================================================
-- REQUIREMENT 8: Display courses along with the number of enrolled students
-- ============================================================================
SELECT
    c.id AS course_id,
    c.course_code,
    c.title AS course_name,
    COUNT(DISTINCT e.student_id) AS enrolled_students_count
FROM courses c
LEFT JOIN classes cl ON c.id = cl.course_id
LEFT JOIN enrollments e ON cl.id = e.class_id
GROUP BY c.id, c.course_code, c.title
ORDER BY enrolled_students_count DESC, c.course_code ASC;

-- ============================================================================
-- REQUIREMENT 9: Find courses with more than five enrolled students
-- ============================================================================
SELECT
    c.id AS course_id,
    c.course_code,
    c.title AS course_name,
    COUNT(DISTINCT e.student_id) AS enrolled_students_count
FROM courses c
INNER JOIN classes cl ON c.id = cl.course_id
INNER JOIN enrollments e ON cl.id = e.class_id
GROUP BY c.id, c.course_code, c.title
HAVING COUNT(DISTINCT e.student_id) > 5
ORDER BY enrolled_students_count DESC;

-- ============================================================================
-- REQUIREMENT 10: Calculate average student attendance
-- (Shows overall average attendance rate + per-student breakdown with MIN/MAX)
-- ============================================================================
-- 10a. Overall average attendance rate across all recorded sessions (%)
-- (Counts 'present' and 'late' as attended; also shows strict 'present'-only rate)
SELECT
    COUNT(*) AS total_attendance_records,
    SUM(CASE WHEN status IN ('present', 'late') THEN 1 ELSE 0 END) AS attended_sessions,
    ROUND(
        AVG(CASE WHEN status IN ('present', 'late') THEN 100.0 ELSE 0.0 END),
        2
    ) AS avg_attendance_percentage,
    ROUND(
        AVG(CASE WHEN status = 'present' THEN 100.0 ELSE 0.0 END),
        2
    ) AS strict_present_percentage
FROM student_attendance;

-- 10b. Average attendance percentage per student (with MIN/MAX date range)
SELECT
    s.roll_number,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(sa.id) AS total_sessions,
    SUM(CASE WHEN sa.status IN ('present', 'late') THEN 1 ELSE 0 END) AS attended_sessions,
    ROUND(
        AVG(CASE WHEN sa.status IN ('present', 'late') THEN 100.0 ELSE 0.0 END),
        2
    ) AS attendance_percentage,
    MIN(sa.attendance_date) AS first_recorded_date,
    MAX(sa.attendance_date) AS last_recorded_date
FROM students s
INNER JOIN student_attendance sa ON s.id = sa.student_id
GROUP BY s.id, s.roll_number, s.first_name, s.last_name
ORDER BY attendance_percentage DESC, s.roll_number ASC;

-- ============================================================================
-- REQUIREMENT 11: Find students who are not enrolled in any course
-- ============================================================================
SELECT
    s.id,
    s.roll_number,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.email,
    s.is_active
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id
WHERE e.id IS NULL
ORDER BY s.roll_number;

-- ============================================================================
-- REQUIREMENT 12: Update student information
-- ============================================================================
UPDATE students
SET
    phone = '+92-323-9998877',
    address = 'House 45, Street 9, Sector F-10/2, Islamabad'
WHERE roll_number = 'STD-2026-003';

-- Verify update
SELECT id, roll_number, first_name, last_name, phone, address
FROM students
WHERE roll_number = 'STD-2026-003';

-- ============================================================================
-- REQUIREMENT 13: Delete a test student
-- ============================================================================
-- Inspect target test student before deleting
SELECT id, roll_number, first_name, last_name, email
FROM students
WHERE roll_number = 'STD-2026-022';

DELETE FROM students
WHERE roll_number = 'STD-2026-022';

-- Verify deletion (0 rows expected)
SELECT id, roll_number, first_name, last_name
FROM students
WHERE roll_number = 'STD-2026-022';

-- ============================================================================
-- REQUIREMENT 14: Demonstrate a transaction with rollback (and commit)
-- ============================================================================
-- Check original grade before transaction
SELECT id, student_id, class_id, status, final_grade
FROM enrollments
WHERE student_id = 1 AND class_id = 1;

-- Transaction 1: ROLLBACK demonstration (changes are undone)
START TRANSACTION;

UPDATE enrollments
SET final_grade = 50.00, status = 'dropped'
WHERE student_id = 1 AND class_id = 1;

-- Inside transaction (uncommitted change)
SELECT id, student_id, class_id, status, final_grade
FROM enrollments
WHERE student_id = 1 AND class_id = 1;

ROLLBACK;

-- After ROLLBACK: original values (89.50, 'active') are preserved
SELECT id, student_id, class_id, status, final_grade
FROM enrollments
WHERE student_id = 1 AND class_id = 1;

-- Transaction 2: COMMIT demonstration (safe permanent update)
START TRANSACTION;

UPDATE courses
SET tuition_fee = tuition_fee + 25.00
WHERE course_code = 'DEV-301';

COMMIT;

-- ============================================================================
-- REQUIREMENT 15: Write at least two subqueries
-- ============================================================================
-- Subquery 1 (Scalar Subquery): Find enrollments scoring above the overall average grade
SELECT
    s.roll_number,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_code,
    e.final_grade
FROM enrollments e
INNER JOIN students s ON e.student_id = s.id
INNER JOIN classes cl ON e.class_id = cl.id
INNER JOIN courses c ON cl.course_id = c.id
WHERE e.final_grade > (
    SELECT AVG(final_grade)
    FROM enrollments
    WHERE final_grade IS NOT NULL
)
ORDER BY e.final_grade DESC;

-- Subquery 2 (IN Subquery): Find students enrolled in 'Database Fundamentals & MySQL' (CS-101)
SELECT
    id,
    roll_number,
    CONCAT(first_name, ' ', last_name) AS student_name,
    email
FROM students
WHERE id IN (
    SELECT e.student_id
    FROM enrollments e
    INNER JOIN classes cl ON e.class_id = cl.id
    INNER JOIN courses c ON cl.course_id = c.id
    WHERE c.course_code = 'CS-101'
)
ORDER BY roll_number;

-- Subquery 3 (Correlated Subquery): List each teacher with their total scheduled classes and enrolled seats
SELECT
    t.employee_code,
    CONCAT(t.first_name, ' ', t.last_name) AS teacher_name,
    t.specialization,
    (
        SELECT COUNT(*)
        FROM classes cl
        WHERE cl.teacher_id = t.id
    ) AS assigned_classes,
    (
        SELECT COUNT(*)
        FROM enrollments e
        INNER JOIN classes cl ON e.class_id = cl.id
        WHERE cl.teacher_id = t.id
    ) AS total_student_enrollments
FROM teachers t
ORDER BY total_student_enrollments DESC;

-- ============================================================================
-- REQUIREMENT 16: Compare a query with and without an appropriate index using EXPLAIN
-- ============================================================================
-- Target column: students.date_of_birth (NOT indexed initially in schema.sql)

-- 16a. BEFORE INDEX: Inspect execution plan (Full Table Scan: type = ALL, key = NULL)
EXPLAIN
SELECT id, roll_number, first_name, last_name, date_of_birth
FROM students
WHERE date_of_birth BETWEEN '2003-01-01' AND '2003-12-31';

-- 16b. Create an appropriate index on date_of_birth
CREATE INDEX idx_students_dob ON students (date_of_birth);

-- 16c. AFTER INDEX: Inspect execution plan (Index Range Scan: type = range, key = idx_students_dob)
EXPLAIN
SELECT id, roll_number, first_name, last_name, date_of_birth
FROM students
WHERE date_of_birth BETWEEN '2003-01-01' AND '2003-12-31';

-- ============================================================================
-- ADDITIONAL DDL DEMO (ALTER TABLE & DROP TABLE on a temporary audit table)
-- Demonstrates remaining study topics safely without modifying core tables.
-- ============================================================================
CREATE TABLE temp_grade_audit (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    note VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

ALTER TABLE temp_grade_audit
    ADD COLUMN created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

DROP TABLE IF EXISTS temp_grade_audit;
