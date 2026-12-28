CREATE DATABASE IF NOT EXISTS sunbeam;

USE sunbeam;


SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS teaching_logs;
DROP TABLE IF EXISTS schedules;
DROP TABLE IF EXISTS modules;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS courses;

SET FOREIGN_KEY_CHECKS = 1;


CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    total_planned_hours DECIMAL(8,3),
    status ENUM('planned', 'ongoing', 'cancelled', 'completed')
        NOT NULL DEFAULT 'planned',

    CHECK (total_planned_hours IS NULL OR total_planned_hours >= 0),
    CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date)
);


CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    designation VARCHAR(100),
    role ENUM('ADMIN', 'STAFF') NOT NULL,
    status ENUM('ACTIVE', 'INACTIVE') NOT NULL DEFAULT 'ACTIVE'
);


CREATE TABLE modules (
    module_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    module_name VARCHAR(150) NOT NULL,
    description TEXT,
    planned_hours DECIMAL(8,2),
    status ENUM('ongoing', 'planned', 'cancelled', 'completed')
        NOT NULL DEFAULT 'planned',

    CHECK (planned_hours IS NULL OR planned_hours >= 0),

    CONSTRAINT fk_modules_courses
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


CREATE TABLE schedules (
    schedule_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    module_id INT NOT NULL,
    staff_id INT NOT NULL,
    schedule_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    session_type ENUM('theory', 'practical') NOT NULL,
    topic VARCHAR(255),
    status ENUM('scheduled', 'completed', 'cancelled')
        NOT NULL DEFAULT 'scheduled',
    created_by INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CHECK (end_time > start_time),

    CONSTRAINT fk_schedules_courses
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_schedules_modules
        FOREIGN KEY (module_id)
        REFERENCES modules(module_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_schedules_staff
        FOREIGN KEY (staff_id)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_schedules_created_by
        FOREIGN KEY (created_by)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


CREATE TABLE teaching_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    schedule_id INT NOT NULL,
    staff_id INT NOT NULL,
    topics_covered TEXT,
    actual_start_time TIME,
    actual_end_time TIME,
    hours_completed DECIMAL(5,2),
    remarks TEXT,
    status ENUM('submitted', 'approved', 'rejected')
        NOT NULL DEFAULT 'submitted',
    reviewed_by INT,
    rejection_reason TEXT,
    reviewed_at TIMESTAMP NULL DEFAULT NULL,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CHECK (hours_completed IS NULL OR hours_completed >= 0),

    CONSTRAINT fk_logs_schedules
        FOREIGN KEY (schedule_id)
        REFERENCES schedules(schedule_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_logs_staff
        FOREIGN KEY (staff_id)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_logs_reviewer
        FOREIGN KEY (reviewed_by)
        REFERENCES users(user_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);


INSERT INTO courses
(course_id, course_name, description, start_date, end_date,
 total_planned_hours, status)
VALUES
(1, 'Full Stack Development', 'MERN Stack Training',
 '2026-01-01', '2026-04-30', 120.000, 'ongoing'),

(2, 'Python Programming', 'Python from basics to advanced',
 '2026-02-01', '2026-05-30', 100.000, 'planned'),

(3, 'Java Programming', 'Core Java and Advanced Java',
 '2026-01-15', '2026-04-15', 90.000, 'ongoing'),

(4, 'Data Science', 'Data Analysis and Machine Learning',
 '2026-03-01', '2026-07-30', 150.000, 'planned'),

(5, 'Database Management', 'SQL and Database Concepts',
 '2025-08-01', '2025-12-30', 80.000, 'completed');

INSERT INTO users
(user_id, name, email, password, phone, designation, role, status)
VALUES
(1, 'Rahul Patil', 'rahul@gmail.com', 'rahul123',
 '9876543210', 'Project Manager', 'ADMIN', 'ACTIVE'),

(2, 'Priya Sharma', 'priya@gmail.com', 'priya123',
 '9876543211', 'Java Trainer', 'STAFF', 'ACTIVE'),

(3, 'Amit Kulkarni', 'amit@gmail.com', 'amit123',
 '9876543212', 'Python Trainer', 'STAFF', 'ACTIVE'),

(4, 'Sneha Joshi', 'sneha@gmail.com', 'sneha123',
 '9876543213', 'MERN Trainer', 'STAFF', 'ACTIVE'),

(5, 'Akash Patil', 'akash@gmail.com', 'akash123',
 '9876543214', 'Data Science Trainer', 'STAFF', 'INACTIVE');


INSERT INTO modules
(module_id, course_id, module_name, description, planned_hours, status)
VALUES
(1, 1, 'HTML and CSS', 'Introduction to HTML and CSS', 20.00, 'ongoing'),

(2, 1, 'JavaScript', 'JavaScript fundamentals and ES6', 30.00, 'ongoing'),

(3, 1, 'React JS', 'Frontend development using React', 35.00, 'planned'),

(4, 2, 'Python Basics', 'Variables, loops and functions', 25.00, 'planned'),

(5, 2, 'Python OOP', 'Object oriented programming', 30.00, 'planned'),

(6, 3, 'Core Java', 'Java fundamentals and OOP concepts', 40.00, 'ongoing'),

(7, 4, 'Machine Learning', 'Introduction to ML algorithms', 50.00, 'planned'),

(8, 5, 'SQL Queries', 'SQL commands and joins', 30.00, 'cancelled');


INSERT INTO schedules
(schedule_id, course_id, module_id, staff_id, schedule_date,
 start_time, end_time, session_type, topic, status, created_by)
VALUES
(1, 1, 1, 4, '2026-12-15', '10:00:00', '12:00:00',
 'theory', 'Introduction to HTML', 'completed', 1),

(2, 1, 2, 4, '2026-12-16', '10:00:00', '12:00:00',
 'practical', 'JavaScript Variables', 'completed', 1),

(3, 1, 2, 4, '2026-12-17', '10:00:00', '12:00:00',
 'theory', 'JavaScript Functions', 'completed', 1),

(4, 3, 6, 2, '2026-12-18', '11:00:00', '13:00:00',
 'theory', 'Java OOP Concepts', 'completed', 1),

(5, 2, 4, 3, '2026-12-22', '10:00:00', '12:00:00',
 'practical', 'Python Loops', 'scheduled', 1),

(6, 4, 7, 5, '2026-12-23', '14:00:00', '16:00:00',
 'theory', 'Introduction to Machine Learning', 'scheduled', 1);



INSERT INTO teaching_logs
(log_id, schedule_id, staff_id, topics_covered,
 actual_start_time, actual_end_time, hours_completed,
 remarks, status, reviewed_by, rejection_reason,
 reviewed_at, submitted_at, updated_at)
VALUES
(1, 1, 4, 'HTML Introduction and Basic Tags',
 '10:00:00', '12:00:00', 2.00,
 'All topics completed successfully',
 'approved', 1, NULL, CURRENT_TIMESTAMP,
 CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(2, 2, 4, 'JavaScript Variables and Data Types',
 '10:05:00', '12:00:00', 1.92,
 'Practical examples demonstrated',
 'approved', 1, NULL, CURRENT_TIMESTAMP,
 CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(3, 3, 4, 'JavaScript Functions',
 '10:00:00', '11:45:00', 1.75,
 'Some topics need revision',
 'submitted', NULL, NULL, NULL,
 CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(4, 4, 2, 'OOP Concepts in Java',
 '11:00:00', '13:00:00', 2.00,
 'Inheritance and polymorphism covered',
 'rejected', 1, 'Please provide more detailed remarks',
 CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);


SHOW TABLES;

SELECT * FROM courses;
SELECT * FROM users;
SELECT * FROM modules;
SELECT * FROM schedules;
SELECT * FROM teaching_logs;


show databases;
