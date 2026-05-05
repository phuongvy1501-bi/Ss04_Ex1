-- PHẦN I: THIẾT KẾ & TẠO BẢNG (DDL)
CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(255) NOT NULL,
    Description TEXT,
    Sessions INT,
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE DEFAULT (CURRENT_DATE),
    UNIQUE (StudentID, CourseID), -- Không cho phép đăng ký trùng khóa học
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Result (
    ResultID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID INT,
    MidtermScore DECIMAL(4,2) CHECK (MidtermScore BETWEEN 0 AND 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore BETWEEN 0 AND 10),
    UNIQUE (StudentID, CourseID), -- Mỗi SV chỉ có một kết quả mỗi khóa
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- PHẦN II: NHẬP DỮ LIỆU BAN ĐẦU
INSERT INTO Student (FullName, DateOfBirth, Email) VALUES 
('Nguyen Van A', '2004-01-01', 'vana@gmail.com'),
('Tran Thi B', '2004-05-15', 'thib@gmail.com'),
('Le Van C', '2003-10-20', 'vanc@gmail.com'),
('Pham Thi D', '2004-12-30', 'thid@gmail.com'),
('Hoang Van E', '2005-03-10', 'vane@gmail.com');

INSERT INTO Instructor (FullName, Email) VALUES 
('Thay Giao Ba', 'thayba@gmail.com'),
('Co Giao Thao', 'cothao@gmail.com'),
('Thay Van', 'thayvan@gmail.com'),
('Co Lien', 'colien@gmail.com'),
('Thay Nam', 'thaynam@gmail.com');

INSERT INTO Course (CourseName, Description, Sessions, InstructorID) VALUES 
('SQL Basic', 'Hoc ve co so du lieu', 15, 1),
('Java Core', 'Lap trinh Java can ban', 20, 2),
('Web Design', 'Thiet ke giao dien Web', 12, 3),
('Python Pro', 'Lap trinh Python nang cao', 18, 1),
('Data Science', 'Khoa hoc du lieu', 25, 4);

INSERT INTO Enrollment (StudentID, CourseID, EnrollmentDate) VALUES 
(1, 1, '2026-05-01'),
(1, 2, '2026-05-01'),
(2, 1, '2026-05-02'),
(3, 3, '2026-05-03'),
(4, 5, '2026-05-04');

INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore) VALUES 
(1, 1, 8.5, 9.0),
(2, 1, 7.0, 6.5),
(3, 3, 9.0, 8.0);

-- PHẦN III: CẬP NHẬT DỮ LIỆU
UPDATE Student SET Email = 'nguyenvana_new@gmail.com' WHERE StudentID = 1;
UPDATE Course SET Description = 'Hoc SQL tu con so 0' WHERE CourseID = 1;
UPDATE Result SET FinalScore = 9.5 WHERE StudentID = 1 AND CourseID = 1;

-- PHẦN IV: XÓA DỮ LIỆU
DELETE FROM Result WHERE StudentID = 4 AND CourseID = 5; 
DELETE FROM Enrollment WHERE StudentID = 4 AND CourseID = 5;

-- PHẦN V: TRUY VẤN DỮ LIỆU
SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;