-- Q1: Create Database and Tables

CREATE DATABASE mern_web_db;
USE mern_web_db;

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) UNIQUE NOT NULL,
    location VARCHAR(50) NOT NULL
);

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50) NOT NULL,
    role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF',
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- Q2: Insert Records

INSERT INTO departments (department_name, location) VALUES
('IT', 'Pune'),
('HR', 'Mumbai'),
('Finance', 'Nashik'),
('Marketing', 'Nagpur'),
('Sales', 'Kolhapur');

INSERT INTO users
(first_name, last_name, email, phone, city, role, department_id)
VALUES
('Rahul', 'Patil', 'rahul@example.com', '9000000001', 'Pune', 'ADMIN', 1),
('Priya', 'Sharma', 'priya@example.com', '9000000002', 'Mumbai', 'STAFF', 2),
('Amit', 'Deshmukh', 'amit@example.com', '9000000003', 'Pune', 'STAFF', 1),
('Sneha', 'Joshi', 'sneha@example.com', '9000000004', 'Nashik', 'STAFF', 3),
('Rohan', 'Shinde', 'rohan@example.com', '9000000005', 'Mumbai', 'ADMIN', 2),
('Neha', 'Pawar', 'neha@example.com', '9000000006', 'Pune', 'STAFF', 1),
('Akash', 'Kadam', 'akash@example.com', '9000000007', 'Nagpur', 'STAFF', 4),
('Pooja', 'Jadhav', 'pooja@example.com', '9000000008', 'Kolhapur', 'STAFF', 5),
('Aditya', 'More', 'aditya@example.com', '9000000009', 'Pune', 'STAFF', 1),
('Sakshi', 'Kulkarni', 'sakshi@example.com', '9000000010', 'Mumbai', 'ADMIN', 2);


-- Q3: Display All Departments and Users

SELECT * FROM departments;

SELECT * FROM users;


-- Q4: Display First Name, Last Name, Email and Phone

SELECT first_name, last_name, email, phone
FROM users;


-- Q5: Display Users from Pune

SELECT * FROM users
WHERE city = 'Pune';


-- Q6: Display Active STAFF Users from Pune

SELECT * FROM users
WHERE city = 'Pune'
AND role = 'STAFF'
AND is_active = TRUE;


-- Q7: Display Users from Mumbai or Nashik

SELECT * FROM users
WHERE city = 'Mumbai' OR city = 'Nashik';


-- Q8: Display Users in Ascending Order of First Name

SELECT * FROM users
ORDER BY first_name ASC;


-- Q9: Display Latest 5 Users

SELECT * FROM users
ORDER BY created_at DESC
LIMIT 5;


-- Q10: Display Users with Their Department Names

SELECT first_name, last_name, department_name
FROM users s
INNER JOIN departments d
ON s.department_id = d.department_id;


-- Q11: Display Users Belonging to IT Department

SELECT first_name, last_name, email
FROM users s
INNER JOIN departments d
ON s.department_id = d.department_id
WHERE department_name = 'IT';


-- Q12: Display Users Working in Mumbai Location

SELECT first_name, last_name, location
FROM users s
INNER JOIN departments d
ON s.department_id = d.department_id
WHERE d.location = 'Mumbai';


-- Q13: Display ADMIN Users with Department Names

SELECT first_name, last_name, department_name
FROM users s
INNER JOIN departments d
ON s.department_id = d.department_id
WHERE s.role = 'ADMIN';


-- Q14: Display Users from Pune with Department Names

SELECT first_name, last_name, city, department_name
FROM users s
INNER JOIN departments d
ON s.department_id = d.department_id
WHERE s.city = 'Pune';


-- Q15: Display Users with Department Details in Ascending Order

SELECT *
FROM users s
INNER JOIN departments d
ON s.department_id = d.department_id
ORDER BY department_name ASC;