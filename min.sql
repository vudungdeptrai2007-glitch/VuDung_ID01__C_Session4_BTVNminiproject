
CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    teacher_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    total_sessions INT,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Instructor(teacher_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    result_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    mid_score FLOAT CHECK (mid_score >= 0 AND mid_score <= 10),
    final_score FLOAT CHECK (final_score >= 0 AND final_score <= 10),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(1, 'Nguyen Van A', '2004-01-01', 'a@gmail.com'),
(2, 'Tran Thi B', '2003-05-02', 'b@gmail.com'),
(3, 'Le Van C', '2004-03-10', 'c@gmail.com'),
(4, 'Pham Thi D', '2002-12-12', 'd@gmail.com'),
(5, 'Hoang Van E', '2003-07-07', 'e@gmail.com');

INSERT INTO Instructor VALUES
(1, 'Thay Nam', 'nam@gmail.com'),
(2, 'Co Hoa', 'hoa@gmail.com'),
(3, 'Thay Long', 'long@gmail.com'),
(4, 'Co Lan', 'lan@gmail.com'),
(5, 'Thay Minh', 'minh@gmail.com');

INSERT INTO Course VALUES
(1, 'SQL', 'Hoc SQL co ban', 10, 1),
(2, 'Java', 'Lap trinh Java', 12, 2),
(3, 'Web', 'HTML CSS JS', 15, 3),
(4, 'Python', 'Hoc Python', 8, 4),
(5, 'C', 'Ngon ngu C', 10, 5);

INSERT INTO Enrollment VALUES
(1,1,1,'2024-01-01'),
(2,1,2,'2024-01-02'),
(3,2,1,'2024-01-03'),
(4,3,3,'2024-01-04'),
(5,4,4,'2024-01-05');

INSERT INTO Result VALUES
(1,1,1,7,8),
(2,1,2,6,7),
(3,2,1,5,6),
(4,3,3,8,9),
(5,4,4,9,10);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET description = 'SQL nang cao'
WHERE course_id = 1;

UPDATE Result
SET final_score = 9
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE enrollment_id = 5;

DELETE FROM Result
WHERE student_id = 4 AND course_id = 4;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;
```
