-- Week 3 Workshop: Student Learning Resource Platform
-- Run this entire script in the project database opened in phpMyAdmin.

SET FOREIGN_KEY_CHECKS = 0;

DROP VIEW IF EXISTS course_resources;
DROP TABLE IF EXISTS resources;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS course_levels;

SET FOREIGN_KEY_CHECKS = 1;

-- 1NF and 3NF:
-- Course levels are stored in a separate table, so beginner/intermediate
-- data is not repeated in every course row.
CREATE TABLE course_levels (
    level_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    level_name VARCHAR(50) NOT NULL,
    PRIMARY KEY (level_id),
    UNIQUE KEY uq_course_levels_level_name (level_name)
) ENGINE=InnoDB;

-- One course is linked to one course level.
CREATE TABLE courses (
    course_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    level_id INT UNSIGNED NOT NULL,
    course_name VARCHAR(150) NOT NULL,
    course_description TEXT NOT NULL,
    duration_weeks TINYINT UNSIGNED NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    image_alt VARCHAR(255) NOT NULL,
    PRIMARY KEY (course_id),
    UNIQUE KEY uq_courses_course_name (course_name),
    CONSTRAINT fk_courses_level
        FOREIGN KEY (level_id)
        REFERENCES course_levels (level_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- One course can have many learning resources.
-- Resource data is kept separate to avoid repeating resource columns.
CREATE TABLE resources (
    resource_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    course_id INT UNSIGNED NOT NULL,
    resource_title VARCHAR(150) NOT NULL,
    resource_type VARCHAR(50) NOT NULL,
    file_url VARCHAR(500) NOT NULL,
    PRIMARY KEY (resource_id),
    CONSTRAINT fk_resources_course
        FOREIGN KEY (course_id)
        REFERENCES courses (course_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- INSERT: Course levels
INSERT INTO course_levels (level_id, level_name) VALUES
    (1, 'Beginner'),
    (2, 'Intermediate');

-- INSERT: Courses
INSERT INTO courses
    (course_id, level_id, course_name, course_description, duration_weeks, image_url, image_alt)
VALUES
    (
        1,
        1,
        'Web Development',
        'Learn HTML, CSS and JavaScript to build modern websites.',
        6,
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpN0w_T4AJJ8Q4UrgdE04wor8NudAVWIsjHM09fPiu0R6B920n4AtDlLMV4',
        'Laptop showing web development code'
    ),
    (
        2,
        1,
        'Database Systems',
        'Understand SQL, relational design and data management.',
        5,
        'https://images.icon-icons.com/1502/PNG/512/officedatabase_103574.png',
        'Server racks representing databases'
    ),
    (
        3,
        2,
        'Algorithms',
        'Master problem solving with sorting, searching and recursion.',
        8,
        'https://media.geeksforgeeks.org/wp-content/uploads/flowchart-3.jpg',
        'Student solving algorithm problems on a whiteboard'
    ),
    (
        4,
        2,
        'Cybersecurity',
        'Learn the foundations of protecting systems and networks.',
        7,
        'https://picsum.photos/seed/cybersecurity/600/300',
        'Computer network security'
    );

-- INSERT: Learning resources
INSERT INTO resources
    (resource_id, course_id, resource_title, resource_type, file_url)
VALUES
    (1, 1, 'HTML & CSS Cheat Sheet', 'Notes', 'resources/html-css-cheat-sheet.pdf'),
    (2, 1, 'Web Development Practice Exercises', 'Exercises', 'resources/web-practice.pdf'),
    (3, 2, 'SQL Practice Questions', 'Exercises', 'resources/sql-practice.pdf'),
    (4, 2, 'Database Systems Slides', 'Slides', 'resources/database-slides.pdf'),
    (5, 3, 'Past Algorithm Exam Papers', 'Exam Paper', 'resources/algorithm-exam.pdf');

-- INNER JOIN: returns only courses that have at least one resource.
SELECT
    c.course_name,
    cl.level_name,
    r.resource_title,
    r.resource_type
FROM courses AS c
INNER JOIN course_levels AS cl ON cl.level_id = c.level_id
INNER JOIN resources AS r ON r.course_id = c.course_id
ORDER BY c.course_name, r.resource_title;

-- LEFT JOIN: returns every course, including Cybersecurity, which has no resource.
-- An unmatched right-hand resource produces NULL values.
SELECT
    c.course_name,
    r.resource_title,
    r.resource_type
FROM courses AS c
LEFT JOIN resources AS r ON r.course_id = c.course_id
ORDER BY c.course_name, r.resource_title;

-- Reusable view based on the INNER JOIN.
CREATE VIEW course_resources AS
SELECT
    c.course_id,
    c.course_name,
    cl.level_name,
    r.resource_id,
    r.resource_title,
    r.resource_type
FROM courses AS c
INNER JOIN course_levels AS cl ON cl.level_id = c.level_id
INNER JOIN resources AS r ON r.course_id = c.course_id;

-- Test the view.
SELECT *
FROM course_resources
ORDER BY course_name, resource_title;

-- COUNT and GROUP BY: number of learning resources for each course.
SELECT
    c.course_name,
    COUNT(r.resource_id) AS resource_count
FROM courses AS c
LEFT JOIN resources AS r ON r.course_id = c.course_id
GROUP BY c.course_id, c.course_name
ORDER BY resource_count DESC, c.course_name;

-- CTE: first count resources, then include zero-resource courses.
WITH ResourceCounts AS (
    SELECT
        course_id,
        COUNT(*) AS resource_count
    FROM resources
    GROUP BY course_id
)
SELECT
    c.course_name,
    COALESCE(rc.resource_count, 0) AS resource_count
FROM courses AS c
LEFT JOIN ResourceCounts AS rc ON rc.course_id = c.course_id
ORDER BY resource_count DESC, c.course_name;
