CREATE DATABASE TrainingCenter;
USE TrainingCenter;


CREATE TABLE students (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender ENUM('Nam','Nu'),
    age INT CHECK(age > 0)
);

CREATE TABLE courses (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    tuition_fee DECIMAL(10,2) CHECK(tuition_fee > 0)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    enroll_date DATE,
    score DECIMAL(4,2) CHECK(score BETWEEN 0 AND 10),

    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


INSERT INTO students(student_id, full_name, gender, age)
VALUES
('SV001','Nguyen Van A','Nam',20),
('SV002','Tran Thi B','Nu',21),
('SV003','Le Van C','Nam',22),
('SV004','Pham Thi D','Nu',19),
('SV005','Hoang Van E','Nam',23),
('SV006','Vo Thi F','Nu',20),
('SV007','Dang Van G','Nam',21),
('SV008','Bui Thi H','Nu',22),
('SV009','Do Van I','Nam',24),
('SV010','Ngo Thi K','Nu',20);


INSERT INTO courses(course_id, course_name, tuition_fee)
VALUES
('KH001','Java',3000000),
('KH002','Python',3500000),
('KH003','MySQL',2500000),
('KH004','ReactJS',4000000),
('KH005','Testing',2800000);


INSERT INTO enrollments(student_id, course_id, enroll_date, score)
VALUES
('SV001','KH001','2026-01-10',8.5),
('SV001','KH002','2026-01-15',9.0),
('SV002','KH001','2026-01-12',7.5),
('SV002','KH003','2026-01-20',8.0),
('SV003','KH002','2026-01-18',9.5),
('SV003','KH004','2026-01-25',8.8),
('SV004','KH005','2026-01-30',6.5),
('SV005','KH001','2026-02-01',7.0),
('SV006','KH002','2026-02-05',8.2),
('SV007','KH003','2026-02-07',7.8),
('SV008','KH004','2026-02-10',9.2),
('SV009','KH005','2026-02-12',6.8),
('SV010','KH001','2026-02-15',8.9),
('SV005','KH002','2026-02-18',8.1),
('SV006','KH004','2026-02-20',9.1);

-- CÂU 1
SELECT * FROM students;

-- CÂU 2
SELECT full_name AS 'Ten Sinh Vien', age AS 'Tuoi'
FROM students;

-- CÂU 3
UPDATE students
SET age = 25
WHERE student_id = 'SV001';

-- CÂU 4
DELETE FROM enrollments
WHERE enrollment_id = 15;

-- CÂU 5
SELECT COUNT(*) AS total_students
FROM students;

-- CÂU 6
SELECT MAX(score) AS highest_score, MIN(score) AS lowest_score, AVG(score) AS average_score
FROM enrollments;

-- CÂU 7
SELECT SUM(tuition_fee) AS total_tuition
FROM courses;

-- CÂU 8
SELECT c.course_name, COUNT(e.student_id) AS total_student 
FROM courses c
LEFT JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- CÂU 9
SELECT c.course_name, AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- CÂU 10
SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.student_id) > 2;

-- CÂU 11
SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score = (
    SELECT MAX(score)
    FROM enrollments
);

-- CÂU 12
SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score = (
    SELECT MIN(score)
    FROM enrollments
);

-- CÂU 13
SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score > (
    SELECT AVG(score)
    FROM enrollments
);

-- CÂU 14
SELECT *
FROM courses
WHERE tuition_fee = (
    SELECT MAX(tuition_fee)
    FROM courses
);

-- CÂU 15
SELECT s.full_name, c.course_name, e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id;

-- CÂU 16
SELECT s.full_name, c.course_name, e.enroll_date
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id;

-- CÂU 17
SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- CÂU 18
SELECT c.course_name, AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- CÂU 19
SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_student DESC
LIMIT 1;

-- CÂU 20
SELECT s.full_name, COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
ORDER BY total_courses DESC
LIMIT 1;

-- CÂU 21
SELECT s.full_name, c.course_name, e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id
WHERE e.score > (
    SELECT AVG(e2.score)
    FROM enrollments e2
    WHERE e2.course_id = e.course_id
);