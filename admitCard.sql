use admitcard


-- Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Gender NVARCHAR(10),
    DOB DATE,
    Email NVARCHAR(100),
    Phone NVARCHAR(15),
    Address NVARCHAR(200),
    PhotoURL NVARCHAR(200)
);

-- Courses Table
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY IDENTITY(1,1),
    CourseName NVARCHAR(100),
    Department NVARCHAR(50),
    DurationYears INT
);

-- AdmitCards Table
CREATE TABLE AdmitCards (
    AdmitCardID INT PRIMARY KEY IDENTITY(1,1),
    StudentID INT FOREIGN KEY REFERENCES Students(StudentID),
    CourseID INT FOREIGN KEY REFERENCES Courses(CourseID),
    ExamName NVARCHAR(100),
    ExamDate DATE,
    ExamCenter NVARCHAR(100),
    RollNumber NVARCHAR(20),
    SeatNumber NVARCHAR(10)
);

-- Insert Sample Students
INSERT INTO Students (FirstName, LastName, Gender, DOB, Email, Phone, Address, PhotoURL)
VALUES
('Amit', 'Sharma', 'Male', '2002-05-15', 'amit.sharma@example.com', '9876543210', 'Delhi, India', 'photos/amit.jpg'),
('Priya', 'Patel', 'Female', '2001-11-23', 'priya.patel@example.com', '9988776655', 'Ahmedabad, India', 'photos/priya.jpg'),
('Rahul', 'Verma', 'Male', '2003-01-10', 'rahul.verma@example.com', '9123456789', 'Lucknow, India', 'photos/rahul.jpg'),
('Sneha', 'Rao', 'Female', '2002-08-05', 'sneha.rao@example.com', '9876123456', 'Bangalore, India', 'photos/sneha.jpg'),
('Arjun', 'Singh', 'Male', '2001-03-19', 'arjun.singh@example.com', '9998887776', 'Jaipur, India', 'photos/arjun.jpg');

-- Insert Sample Courses
INSERT INTO Courses (CourseName, Department, DurationYears)
VALUES
('B.Sc Computer Science', 'Science', 3),
('B.Com Accounting', 'Commerce', 3),
('B.A English Literature', 'Arts', 3),
('B.Tech Information Technology', 'Engineering', 4),
('MBA Business Management', 'Management', 2);

-- Insert Sample Admit Cards
INSERT INTO AdmitCards (StudentID, CourseID, ExamName, ExamDate, ExamCenter, RollNumber, SeatNumber)
VALUES
(1, 1, 'Semester 2 Final Exam', '2025-06-10', 'Delhi Exam Center', 'CS2025001', 'A12'),
(2, 2, 'Semester 4 Mid Exam', '2025-06-12', 'Ahmedabad Exam Hall', 'BC2025002', 'B15'),
(3, 4, 'Semester 1 Final Exam', '2025-06-15', 'Lucknow City Center', 'BT2025003', 'C10'),
(4, 3, 'Semester 5 Final Exam', '2025-06-18', 'Bangalore Hall A', 'BA2025004', 'D05'),
(5, 5, 'Semester 3 Mid Exam', '2025-06-20', 'Jaipur Campus Hall', 'MBA2025005', 'E22');
