CREATE DATABASE Online_Learning;
USE Online_Learning;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Instructor (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT NOT NULL,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT NOT NULL,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2),
    final_score DECIMAL(4,2),

    UNIQUE (student_id, course_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A', '2000-01-01', 'a@gmail.com'),
('Tran Thi B', '2001-02-02', 'b@gmail.com'),
('Le Van C', '2000-03-03', 'c@gmail.com'),
('Pham Thi D', '2002-04-04', 'd@gmail.com'),
('Hoang Van E', '2001-05-05', 'e@gmail.com');

INSERT INTO Instructor (full_name, email) VALUES
('Nguyen Van T1', 't1@gmail.com'),
('Tran Van T2', 't2@gmail.com'),
('Le Van T3', 't3@gmail.com'),
('Pham Van T4', 't4@gmail.com'),
('Hoang Van T5', 't5@gmail.com');

INSERT INTO Course (course_name, description, total_sessions, instructor_id) VALUES
('SQL Basic', 'Hoc SQL co ban', 20, 1),
('Java Core', 'Lap trinh Java', 25, 2),
('Web Dev', 'HTML CSS JS', 30, 3),
('Python', 'Python co ban', 15, 4),
('Data Science', 'Khoa hoc du lieu', 40, 5);


INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
(1,1,7.5,8.0),
(1,2,6.5,7.0),
(2,1,8.0,9.0),
(2,3,7.0,8.5),
(3,2,5.5,6.0);

-- cập nhật email
UPDATE Student
SET email = 'hoanganhvu@gmail.com'
WHERE student_id = 1;


UPDATE Course
SET description = 'Học MySQL'
WHERE course_id = 1;


UPDATE Result
SET final_score = 9.5
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE student_id = 5 AND course_id = 3;


DELETE FROM Result
WHERE student_id = 5 AND course_id = 3;


SELECT * 
FROM Student;

SELECT * 
FROM Instructor;

SELECT * 
FROM Course;

SELECT * 
FROM Enrollment;

SELECT * 
FROM Result;