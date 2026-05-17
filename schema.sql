-- ============================================================
--  STUDENT DATABASE MANAGEMENT SYSTEM
--  SQL Schema & Queries
--  Author: Vidyasri R
--  Description: Relational database for managing students,
--               courses, enrollments, grades, and attendance.
-- ============================================================

-- ─────────────────────────────────────────
-- DROP TABLES (for clean re-run)
-- ─────────────────────────────────────────
DROP TABLE IF EXISTS student_achievements;
DROP TABLE IF EXISTS achievements;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS grades;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

-- ─────────────────────────────────────────
-- TABLE: students
-- ─────────────────────────────────────────
CREATE TABLE students (
    student_id   INTEGER      PRIMARY KEY AUTOINCREMENT,
    name         VARCHAR(100) NOT NULL,
    dob          DATE         NOT NULL,
    contact      VARCHAR(50)  NOT NULL,
    address      VARCHAR(200) NOT NULL,
    created_at   DATETIME     DEFAULT CURRENT_TIMESTAMP,
    updated_at   DATETIME     DEFAULT CURRENT_TIMESTAMP
);

-- ─────────────────────────────────────────
-- TABLE: courses
-- ─────────────────────────────────────────
CREATE TABLE courses (
    course_id    INTEGER      PRIMARY KEY AUTOINCREMENT,
    course_name  VARCHAR(100) NOT NULL,
    credit_hours INTEGER      NOT NULL CHECK (credit_hours > 0),
    created_at   DATETIME     DEFAULT CURRENT_TIMESTAMP,
    updated_at   DATETIME     DEFAULT CURRENT_TIMESTAMP
);

-- ─────────────────────────────────────────
-- TABLE: enrollments
-- ─────────────────────────────────────────
CREATE TABLE enrollments (
    enrollment_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id      INTEGER NOT NULL,
    course_id       INTEGER NOT NULL,
    enrollment_date DATE    DEFAULT CURRENT_DATE,
    created_at      DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)   ON DELETE CASCADE,
    UNIQUE (student_id, course_id)
);

-- ─────────────────────────────────────────
-- TABLE: grades
-- ─────────────────────────────────────────
CREATE TABLE grades (
    grade_id   INTEGER       PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER       NOT NULL,
    course_id  INTEGER       NOT NULL,
    marks      DECIMAL(5,2)  NOT NULL CHECK (marks >= 0 AND marks <= 100),
    grade      VARCHAR(2)    NOT NULL,
    created_at DATETIME      DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)   ON DELETE CASCADE
);

-- ─────────────────────────────────────────
-- TABLE: attendance
-- ─────────────────────────────────────────
CREATE TABLE attendance (
    attendance_id INTEGER     PRIMARY KEY AUTOINCREMENT,
    student_id    INTEGER     NOT NULL,
    course_id     INTEGER     NOT NULL,
    date          DATE        NOT NULL,
    status        VARCHAR(10) NOT NULL CHECK (status IN ('present', 'absent', 'late')),
    created_at    DATETIME    DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)   ON DELETE CASCADE
);

-- ─────────────────────────────────────────
-- TABLE: achievements
-- ─────────────────────────────────────────
CREATE TABLE achievements (
    achievement_id  INTEGER      PRIMARY KEY AUTOINCREMENT,
    title           VARCHAR(100) NOT NULL,
    description     VARCHAR(255) NOT NULL,
    points          INTEGER      DEFAULT 10,
    category        VARCHAR(50)  NOT NULL,
    criteria_type   VARCHAR(50)  NOT NULL,
    criteria_value  REAL         NOT NULL,
    created_at      DATETIME     DEFAULT CURRENT_TIMESTAMP
);

-- ─────────────────────────────────────────
-- TABLE: student_achievements
-- ─────────────────────────────────────────
CREATE TABLE student_achievements (
    id             INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id     INTEGER NOT NULL,
    achievement_id INTEGER NOT NULL,
    date_achieved  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id)     REFERENCES students(student_id)         ON DELETE CASCADE,
    FOREIGN KEY (achievement_id) REFERENCES achievements(achievement_id) ON DELETE CASCADE
);

-- ─────────────────────────────────────────
-- INDEXES (performance optimization)
-- ─────────────────────────────────────────
CREATE INDEX idx_grades_student    ON grades(student_id);
CREATE INDEX idx_grades_course     ON grades(course_id);
CREATE INDEX idx_attendance_student ON attendance(student_id);
CREATE INDEX idx_attendance_date   ON attendance(date);
CREATE INDEX idx_enrollments_student ON enrollments(student_id);

-- ─────────────────────────────────────────
-- SAMPLE DATA
-- ─────────────────────────────────────────
INSERT INTO students (name, dob, contact, address) VALUES
    ('Vidyasri R',    '2005-06-15', '7010058380', 'Woraiyur, Trichy'),
    ('Ananya K',      '2004-09-22', '9876543210', 'Anna Nagar, Chennai'),
    ('Ravi Shankar',  '2005-01-10', '8765432109', 'RS Puram, Coimbatore'),
    ('Priya M',       '2004-12-05', '7654321098', 'Madurai, Tamil Nadu'),
    ('Karthik S',     '2005-03-18', '6543210987', 'Salem, Tamil Nadu');

INSERT INTO courses (course_name, credit_hours) VALUES
    ('Data Structures',            4),
    ('Database Management Systems',3),
    ('Artificial Intelligence',    4),
    ('Machine Learning',           4),
    ('Web Technology',             3);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
    (1, 1, '2024-06-01'), (1, 2, '2024-06-01'), (1, 3, '2024-06-01'),
    (2, 1, '2024-06-01'), (2, 2, '2024-06-01'), (2, 4, '2024-06-01'),
    (3, 2, '2024-06-01'), (3, 3, '2024-06-01'), (3, 5, '2024-06-01'),
    (4, 1, '2024-06-01'), (4, 4, '2024-06-01'), (4, 5, '2024-06-01'),
    (5, 2, '2024-06-01'), (5, 3, '2024-06-01'), (5, 4, '2024-06-01');

INSERT INTO grades (student_id, course_id, marks, grade) VALUES
    (1, 1, 88.5, 'A'), (1, 2, 92.0, 'A+'), (1, 3, 79.0, 'B+'),
    (2, 1, 74.0, 'B'), (2, 2, 85.0, 'A'),  (2, 4, 91.5, 'A+'),
    (3, 2, 67.5, 'C'), (3, 3, 78.0, 'B+'), (3, 5, 82.0, 'A'),
    (4, 1, 95.0, 'A+'), (4, 4, 88.0, 'A'),(4, 5, 70.0, 'B'),
    (5, 2, 61.0, 'C'), (5, 3, 84.5, 'A'), (5, 4, 77.0, 'B+');

INSERT INTO attendance (student_id, course_id, date, status) VALUES
    (1, 1, '2024-07-01', 'present'), (1, 1, '2024-07-02', 'present'),
    (1, 2, '2024-07-01', 'absent'),  (1, 2, '2024-07-02', 'present'),
    (2, 1, '2024-07-01', 'late'),    (2, 1, '2024-07-02', 'present'),
    (3, 2, '2024-07-01', 'present'), (3, 2, '2024-07-02', 'absent'),
    (4, 1, '2024-07-01', 'present'), (4, 1, '2024-07-02', 'present'),
    (5, 2, '2024-07-01', 'absent'),  (5, 2, '2024-07-02', 'present');

INSERT INTO achievements (title, description, points, category, criteria_type, criteria_value) VALUES
    ('Top Scorer',      'Scored above 90 in any subject',      50, 'academic',   'max_marks',       90.0),
    ('Perfect Attendance','100% attendance in a course',        30, 'attendance', 'attendance_rate', 100.0),
    ('All Rounder',     'Enrolled in 3+ courses with A grade', 40, 'academic',   'course_count',    3.0);

-- ─────────────────────────────────────────
-- VIEWS
-- ─────────────────────────────────────────

-- Student Report Card View
CREATE VIEW student_report AS
SELECT
    s.student_id,
    s.name                          AS student_name,
    c.course_name,
    g.marks,
    g.grade,
    ROUND(AVG(g.marks) OVER (PARTITION BY s.student_id), 2) AS avg_marks
FROM students s
JOIN grades     g ON s.student_id = g.student_id
JOIN courses    c ON g.course_id  = c.course_id;

-- Attendance Summary View
CREATE VIEW attendance_summary AS
SELECT
    s.name                          AS student_name,
    c.course_name,
    COUNT(*)                        AS total_classes,
    SUM(CASE WHEN a.status = 'present' THEN 1 ELSE 0 END) AS classes_attended,
    ROUND(
        100.0 * SUM(CASE WHEN a.status = 'present' THEN 1 ELSE 0 END) / COUNT(*),
        2
    )                               AS attendance_percentage
FROM attendance a
JOIN students s ON a.student_id = s.student_id
JOIN courses  c ON a.course_id  = c.course_id
GROUP BY s.student_id, c.course_id;

-- ─────────────────────────────────────────
-- KEY QUERIES (for write-up demonstration)
-- ─────────────────────────────────────────

-- 1. Top 3 students by average marks
SELECT s.name, ROUND(AVG(g.marks), 2) AS avg_marks
FROM students s
JOIN grades g ON s.student_id = g.student_id
GROUP BY s.student_id
ORDER BY avg_marks DESC
LIMIT 3;

-- 2. Students with below 75% attendance
SELECT student_name, course_name, attendance_percentage
FROM attendance_summary
WHERE attendance_percentage < 75;

-- 3. All students enrolled in a specific course with their grade
SELECT s.name, g.marks, g.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades     g ON s.student_id = g.student_id AND e.course_id = g.course_id
WHERE e.course_id = 2
ORDER BY g.marks DESC;

-- 4. Count of students per grade category
SELECT grade, COUNT(*) AS total_students
FROM grades
GROUP BY grade
ORDER BY grade;

-- 5. Students who scored highest in each course
SELECT c.course_name, s.name, g.marks
FROM grades g
JOIN students s ON g.student_id = s.student_id
JOIN courses  c ON g.course_id  = c.course_id
WHERE g.marks = (
    SELECT MAX(g2.marks) FROM grades g2 WHERE g2.course_id = g.course_id
);
