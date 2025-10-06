create database Teacher;
use Teacher;
CREATE TABLE Teacher (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT DEFAULT 0,
    gender VARCHAR(10) CHECK (gender IN ('Male','Female')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO Teacher (first_name, last_name, email, age, gender) VALUES
('Alice', 'Anderson', 'alice.anderson@example.com', 35, 'Female'),
('Bob', 'Brown', 'bob.brown@example.com', 32, 'Male'),
('Cathy', 'Clark', 'cathy.clark@example.com', 29, 'Female'),
('David', 'Dixon', 'david.dixon@example.com', 50, 'Male'),
('Eva', 'Evans', 'eva.evans@example.com', 38, 'Female'),
('Frank', 'Foster', 'frank.foster@example.com', 45, 'Male'),
('Grace', 'Green', 'grace.green@example.com', 31, 'Female');

ALTER TABLE Teacher ADD CONSTRAINT unique_email UNIQUE (email);
ALTER TABLE Teacher ADD CONSTRAINT UNIQUE (email);
select * from Teacher;
ALTER TABLE teacher ADD CONSTRAINT check_age CHECK (age >= 10);
SELECT age, COUNT(*) AS total_teacher FROM Teacher GROUP BY age;
SELECT gender, COUNT(*) AS total_gender FROM Teacher GROUP BY gender;
SELECT age, COUNT(*) AS total_teacher FROM Teacher GROUP BY age HAVING COUNT(*) > 2;
