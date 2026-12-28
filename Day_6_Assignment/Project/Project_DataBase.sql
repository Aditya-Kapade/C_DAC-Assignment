CREATE DATABASE IF NOT EXISTS course_management_db;

USE course_management_db;


DROP TABLE IF EXISTS teaching_logs;
DROP TABLE IF EXISTS schedule_staff;
DROP TABLE IF EXISTS daily_schedules;
DROP TABLE IF EXISTS weekly_schedules;
DROP TABLE IF EXISTS schedules;
DROP TABLE IF EXISTS modules;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS users;


CREATE TABLE users (
    user_id INT AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    designation VARCHAR(100) NOT NULL,

    role ENUM('Admin', 'Staff') NOT NULL,

    status ENUM('active', 'inactive')
        NOT NULL DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_userId
        PRIMARY KEY(user_id),

    CONSTRAINT chk_phone
        CHECK(phone REGEXP '^[6-9][0-9]{9}$')
) ENGINE=InnoDB;


CREATE TABLE courses (
    course_id INT AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_planned_hours DECIMAL(5,2) NOT NULL,

    status ENUM('upcoming', 'ongoing', 'completed')
        NOT NULL DEFAULT 'upcoming',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_courseId
        PRIMARY KEY(course_id),

    CONSTRAINT chk_course_dates
        CHECK(end_date > start_date),

    CONSTRAINT chk_totalPlannedHours
        CHECK(total_planned_hours > 0)
) ENGINE=InnoDB;


-- ==========================================
-- 3. MODULES TABLE
-- ==========================================

CREATE TABLE modules (
    module_id INT AUTO_INCREMENT,
    course_id INT NOT NULL,
    module_name VARCHAR(150) NOT NULL,
    description TEXT,
    planned_hours DECIMAL(5,2) NOT NULL,

    status ENUM('upcoming', 'ongoing', 'completed')
        NOT NULL DEFAULT 'upcoming',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_moduleId
        PRIMARY KEY(module_id),

    CONSTRAINT uq_module_course
        UNIQUE(module_id, course_id),

    CONSTRAINT fk_module_course
        FOREIGN KEY(course_id)
        REFERENCES courses(course_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT chk_plannedHours
        CHECK(planned_hours > 0)
) ENGINE=InnoDB;


CREATE TABLE weekly_schedules (
    weekly_schedule_id INT AUTO_INCREMENT,
    course_id INT NOT NULL,
    module_id INT NOT NULL,

    start_date DATE NOT NULL,
    end_date DATE NOT NULL,

    working_days JSON NOT NULL,
    sessions JSON NOT NULL,

    created_by INT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_weeklyScheduleId
        PRIMARY KEY(weekly_schedule_id),

    CONSTRAINT uq_weekly_course_module
        UNIQUE(weekly_schedule_id, course_id, module_id),

    CONSTRAINT fk_weekly_course
        FOREIGN KEY(course_id)
        REFERENCES courses(course_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_weekly_module_course
        FOREIGN KEY(module_id, course_id)
        REFERENCES modules(module_id, course_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_weekly_createdBy
        FOREIGN KEY(created_by)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT chk_weekly_dates
        CHECK(end_date >= start_date),

    CONSTRAINT chk_weekly_duration
        CHECK(DATEDIFF(end_date, start_date) BETWEEN 0 AND 6),

    CONSTRAINT chk_working_days
        CHECK(
            JSON_TYPE(working_days) = 'ARRAY'
            AND JSON_LENGTH(working_days) BETWEEN 1 AND 7
        ),

    CONSTRAINT chk_weekly_sessions
        CHECK(
            JSON_TYPE(sessions) = 'ARRAY'
            AND JSON_LENGTH(sessions) > 0
        )
) ENGINE=InnoDB;


CREATE TABLE daily_schedules (
    schedule_id INT AUTO_INCREMENT,

    weekly_schedule_id INT DEFAULT NULL,

    course_id INT NOT NULL,
    module_id INT NOT NULL,

    schedule_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,

    session_type ENUM('theory', 'lab', 'practical')
        NOT NULL,

    topic VARCHAR(255) NOT NULL,

    status ENUM(
        'scheduled',
        'completed',
        'missed',
        'cancelled'
    ) NOT NULL DEFAULT 'scheduled',

    created_by INT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_dailyScheduleId
        PRIMARY KEY(schedule_id),

    CONSTRAINT fk_daily_weekly
        FOREIGN KEY(weekly_schedule_id, course_id, module_id)
        REFERENCES weekly_schedules(
            weekly_schedule_id, course_id, module_id
        )
        ON DELETE CASCADE
        ON UPDATE RESTRICT,

    CONSTRAINT fk_daily_course
        FOREIGN KEY(course_id)
        REFERENCES courses(course_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_daily_module_course
        FOREIGN KEY(module_id, course_id)
        REFERENCES modules(module_id, course_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_daily_createdBy
        FOREIGN KEY(created_by)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT chk_daily_time
        CHECK(start_time < end_time),

    CONSTRAINT chk_daily_clock_time
        CHECK(
            start_time >= '00:00:00'
            AND end_time <= '23:59:59'
        ),

    INDEX idx_daily_date(schedule_date),

    INDEX idx_daily_course_date(
        course_id, schedule_date
    ),

    INDEX idx_daily_date_time(
        schedule_date, start_time, end_time
    ),

    INDEX idx_daily_status(status)
) ENGINE=InnoDB;


CREATE TABLE schedule_staff (
    schedule_id INT NOT NULL,
    staff_id INT NOT NULL,

    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_scheduleStaff
        PRIMARY KEY(schedule_id, staff_id),

    CONSTRAINT fk_assignment_schedule
        FOREIGN KEY(schedule_id)
        REFERENCES daily_schedules(schedule_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_assignment_staff
        FOREIGN KEY(staff_id)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    INDEX idx_assignment_staff(staff_id)
) ENGINE=InnoDB;


CREATE TABLE teaching_logs (
    log_id INT AUTO_INCREMENT,

    schedule_id INT NOT NULL,
    staff_id INT NOT NULL,

    topics_covered TEXT NOT NULL,

    actual_start_time TIME NOT NULL,
    actual_end_time TIME NOT NULL,

    hours_completed DECIMAL(5,2) NOT NULL,

    remarks TEXT,

    status ENUM('pending', 'approved', 'rejected')
        NOT NULL DEFAULT 'pending',

    reviewed_by INT DEFAULT NULL,
    rejected_reason TEXT,
    reviewed_at TIMESTAMP DEFAULT NULL,

    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_logId
        PRIMARY KEY(log_id),

    CONSTRAINT uq_schedule_staff_log
        UNIQUE(schedule_id, staff_id),

    CONSTRAINT fk_log_schedule
        FOREIGN KEY(schedule_id)
        REFERENCES daily_schedules(schedule_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_log_staff
        FOREIGN KEY(staff_id)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_log_assignment
        FOREIGN KEY(schedule_id, staff_id)
        REFERENCES schedule_staff(schedule_id, staff_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_log_reviewedBy
        FOREIGN KEY(reviewed_by)
        REFERENCES users(user_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CONSTRAINT chk_log_time
        CHECK(actual_start_time < actual_end_time),

    CONSTRAINT chk_log_clock_time
        CHECK(
            actual_start_time >= '00:00:00'
            AND actual_end_time <= '23:59:59'
        ),

    CONSTRAINT chk_hoursCompleted
        CHECK(hours_completed > 0),

    CONSTRAINT chk_rejection_reason
        CHECK(
            status <> 'rejected'
            OR (
                rejected_reason IS NOT NULL
                AND CHAR_LENGTH(TRIM(rejected_reason)) > 0
            )
        ),

    INDEX idx_log_staff(staff_id),

    INDEX idx_log_status(status),

    INDEX idx_log_staff_status(staff_id, status)
) ENGINE=InnoDB;


SHOW TABLES;

DESC users;
DESC courses;
DESC modules;
DESC weekly_schedules;
DESC daily_schedules;
DESC schedule_staff;
DESC teaching_logs;


SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    DELETE_RULE,
    UPDATE_RULE
FROM information_schema.REFERENTIAL_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'course_management_db';


SELECT
    tc.TABLE_NAME,
    tc.CONSTRAINT_NAME,
    cc.CHECK_CLAUSE
FROM information_schema.TABLE_CONSTRAINTS tc
JOIN information_schema.CHECK_CONSTRAINTS cc
    ON tc.CONSTRAINT_SCHEMA = cc.CONSTRAINT_SCHEMA
    AND tc.CONSTRAINT_NAME = cc.CONSTRAINT_NAME
WHERE tc.CONSTRAINT_SCHEMA = 'course_management_db'
    AND tc.CONSTRAINT_TYPE = 'CHECK';


SELECT COUNT(*) AS total_tables
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'course_management_db'
    AND TABLE_TYPE = 'BASE TABLE';