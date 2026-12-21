CREATE DATABASE Project;
SHOW DATABASES;
USE Project;


CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    designation VARCHAR(100),
    role ENUM('ADMIN', 'STAFF'),
    status ENUM('ACTIVE', 'INACTIVE')
);


CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_planned_hours DECIMAL(8,2) NOT NULL,
    status ENUM('PLANNED', 'ONGOING', 'COMPLETED', 'CANCELLED')
);


CREATE TABLE modules (
    module_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    module_name VARCHAR(150) NOT NULL,
    description TEXT,
    planned_hours DECIMAL(8,2) NOT NULL,
    status ENUM('PLANNED', 'ONGOING', 'CANCELLED'),

    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);


CREATE TABLE schedules (
    schedule_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    module_id INT NOT NULL,
    staff_id INT NOT NULL,
    schedule_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    session_type ENUM('THEORY', 'PRACTICAL') NOT NULL,
    topic VARCHAR(255),
    status ENUM('SCHEDULED', 'COMPLETED', 'CANCELLED'),
    created_by INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (course_id)
    REFERENCES courses(course_id),

    FOREIGN KEY (module_id)
    REFERENCES modules(module_id),

    FOREIGN KEY (staff_id)
    REFERENCES users(user_id),

    FOREIGN KEY (created_by)
    REFERENCES users(user_id)
);

DROP TABLE teaching_logs;
CREATE TABLE teaching_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    schedule_id INT NOT NULL,
    staff_id INT NOT NULL,
    topics_covered TEXT NOT NULL,
    actual_start_time TIME NOT NULL,
    actual_end_time TIME NOT NULL,
    hours_completed DECIMAL(5,2) NOT NULL,
    remarks TEXT,
    status ENUM('SUBMITTED', 'APPROVED', 'REJECTED'),
    reviewed_by INT,
    rejection_reason TEXT,
    reviewed_at TIMESTAMP,
    submitted_at TIMESTAMP,
    updated_at TIMESTAMP,

    FOREIGN KEY (schedule_id)
    REFERENCES schedules(schedule_id),

    FOREIGN KEY (staff_id)
    REFERENCES users(user_id),

    FOREIGN KEY (reviewed_by)
    REFERENCES users(user_id)
);

SHOW TABLES;


INSERT INTO users
(name, email, password, phone, designation, role, status)
VALUES
('Rahul Patil', 'rahul@gmail.com', 'rahul123', '9876543210', 'Administrator', 'ADMIN', 'ACTIVE'),
('Amit Sharma', 'amit@gmail.com', 'amit123', '9876543211', 'Java Trainer', 'STAFF', 'ACTIVE'),
('Priya Desai', 'priya@gmail.com', 'priya123', '9876543212', 'Web Developer', 'STAFF', 'ACTIVE'),
('Sneha Kulkarni', 'sneha@gmail.com', 'sneha123', '9876543213', 'Python Trainer', 'STAFF', 'ACTIVE'),
('Rohit More', 'rohit@gmail.com', 'rohit123', '9876543214', 'Database Trainer', 'STAFF', 'INACTIVE');


INSERT INTO courses
(course_name, description, start_date, end_date, total_planned_hours, status)
VALUES
('Java Full Stack', 'Complete Java Full Stack Development', '2026-12-01', '2027-03-31', 300.00, 'ONGOING'),
('MERN Stack', 'Full Stack Web Development using MERN', '2026-12-15', '2027-04-15', 350.00, 'ONGOING'),
('Python Programming', 'Core and Advanced Python Programming', '2027-01-01', '2027-02-28', 150.00, 'PLANNED');


INSERT INTO modules
(course_id, module_name, description, planned_hours, status)
VALUES
(1, 'Core Java', 'Java basics and OOP concepts', 80.00, 'ONGOING'),
(1, 'Advanced Java', 'JDBC, Servlet and JSP', 100.00, 'PLANNED'),
(2, 'HTML and CSS', 'Frontend development basics', 60.00, 'ONGOING'),
(2, 'JavaScript', 'JavaScript fundamentals', 80.00, 'PLANNED'),
(2, 'React JS', 'Frontend development using React', 100.00, 'PLANNED'),
(3, 'Python Basics', 'Introduction to Python programming', 50.00, 'PLANNED');


INSERT INTO schedules
(course_id, module_id, staff_id, schedule_date, start_time, end_time, session_type, topic, status, created_by)
VALUES
(1, 1, 2, '2026-12-22', '09:00:00', '11:00:00', 'THEORY', 'Introduction to Java', 'COMPLETED', 1),
(1, 1, 2, '2026-12-23', '11:00:00', '13:00:00', 'PRACTICAL', 'Java Variables and Data Types', 'SCHEDULED', 1),
(2, 3, 3, '2026-12-22', '09:00:00', '11:00:00', 'THEORY', 'HTML Fundamentals', 'COMPLETED', 1),
(2, 4, 3, '2026-12-24', '11:00:00', '13:00:00', 'PRACTICAL', 'JavaScript Functions', 'SCHEDULED', 1),
(3, 6, 4, '2027-01-02', '10:00:00', '12:00:00', 'THEORY', 'Python Introduction', 'SCHEDULED', 1);


INSERT INTO teaching_logs
(schedule_id, staff_id, topics_covered, actual_start_time, actual_end_time, hours_completed, remarks, status, reviewed_by, rejection_reason, reviewed_at, submitted_at, updated_at)
VALUES
(1, 2, 'Java Introduction, Variables and Data Types', '09:00:00', '11:00:00', 2.00, 'Session completed successfully', 'APPROVED', 1, NULL, '2026-12-22 12:00:00', '2026-12-22 11:15:00', '2026-12-22 12:00:00'),
(3, 3, 'HTML Tags, Forms and Tables', '09:00:00', '11:00:00', 2.00, 'HTML practical completed', 'SUBMITTED', NULL, NULL, NULL, '2026-12-22 11:15:00', NULL),
(1, 2, 'Introduction to Java and OOP', '09:00:00', '11:00:00', 2.00, 'Topics need further explanation', 'REJECTED', 1, 'Incomplete topics covered', '2026-12-23 12:00:00', '2026-12-23 11:15:00', '2026-12-23 12:00:00');

SELECT * FROM users;
SELECT * FROM courses;
SELECT * FROM modules;
SELECT * FROM schedules;
SELECT * FROM teaching_logs;