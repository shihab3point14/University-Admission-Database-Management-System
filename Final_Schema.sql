-- 1. CLEAN START: Drop Database if they exist
DROP DATABASE IF EXISTS University_Admission_DB;

-- 2. Create and Select Database
CREATE DATABASE University_Admission_DB;
USE University_Admission_DB;

-- 1. Account Table
CREATE TABLE Account (
    Account_ID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50) NOT NULL UNIQUE,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) NOT NULL,
    Password VARCHAR(255) NOT NULL
);

-- 2. Applicant Table
CREATE TABLE Applicant (
    Account_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    DOB DATE NOT NULL,
    Nationality VARCHAR(50) DEFAULT 'Bangladeshi',
    Religion VARCHAR(20),
    Place_of_Birth VARCHAR(50),
    Blood_Group ENUM('A+','A-','B+','B-','O+','O-','AB+','AB-'),
    Gender ENUM('Male', 'Female'),
    Marital_Status ENUM('Single', 'Married'),
    FOREIGN KEY (Account_ID) REFERENCES Account(Account_ID) ON DELETE CASCADE
);

-- 3. Parents_Information
CREATE TABLE Parents_Information (
    Applicant_ID INT PRIMARY KEY,
    Father_Name VARCHAR(100) NOT NULL,
    Father_Phone VARCHAR(15),
    Father_Occupation VARCHAR(50),
    Mother_Name VARCHAR(100) NOT NULL,
    Mother_Phone VARCHAR(15),
    Mother_Occupation VARCHAR(50),
    Local_Guardian_Name VARCHAR(100),
    Local_Guardian_Phone VARCHAR(15),
    Parents_Monthly_Income DECIMAL(10, 2),
    FOREIGN KEY (Applicant_ID) REFERENCES Applicant(Account_ID) ON DELETE CASCADE
);

-- 4. Address Table
CREATE TABLE Address (
    Address_ID INT AUTO_INCREMENT PRIMARY KEY,
    Applicant_ID INT NOT NULL,
    Address_Type ENUM('Present', 'Permanent', 'Guardian'),
    House_No VARCHAR(50),
    Village VARCHAR(100),
    Post_Office VARCHAR(50),
    District VARCHAR(50),
    FOREIGN KEY (Applicant_ID) REFERENCES Applicant(Account_ID) ON DELETE CASCADE
);

-- 5. Academic_Information
CREATE TABLE Academic_Information (
    Academic_ID INT AUTO_INCREMENT PRIMARY KEY,
    Applicant_ID INT NOT NULL,
    Exam_Level ENUM('SSC', 'HSC') NOT NULL,
    Board VARCHAR(50),
    Passing_Year INT,
    Roll VARCHAR(20),
    Reg_No VARCHAR(20),
    GPA DECIMAL(3, 2),
    `Group` VARCHAR(20),
    FOREIGN KEY (Applicant_ID) REFERENCES Applicant(Account_ID) ON DELETE CASCADE
);

-- 6. Academic_Subject_Grade
CREATE TABLE Academic_Subject_Grade (
    Grade_ID INT AUTO_INCREMENT PRIMARY KEY,
    Academic_ID INT NOT NULL,
    Subject_Name VARCHAR(50),
    Marks INT NOT NULL,
    FOREIGN KEY (Academic_ID) REFERENCES Academic_Information(Academic_ID) ON DELETE CASCADE
);

-- 7. Application Table
CREATE TABLE Application (
    Application_ID INT AUTO_INCREMENT PRIMARY KEY,
    Applicant_ID INT NOT NULL,
    Unit ENUM('A', 'B', 'C', 'D') NOT NULL,
    Payment_Status ENUM('Pending', 'Paid', 'Failed') DEFAULT 'Pending',
    Question_Language ENUM('Bangla', 'English') DEFAULT 'Bangla',
    Disability ENUM('Yes', 'No') DEFAULT 'No',
    Exam_Center_Choice ENUM('JU','DU','RU','CU'),
    FOREIGN KEY (Applicant_ID) REFERENCES Applicant(Account_ID) ON DELETE CASCADE
);

-- 8. Payment Table
CREATE TABLE Payment (
    Payment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Application_ID INT NOT NULL,
    Payment_Purpose ENUM('Exam','Enrollment'),
    Amount DECIMAL(10, 2) NOT NULL,
    Payment_Method ENUM('bKash','Nagad','Rocket','Bank'),
    Payment_Account_Number VARCHAR(20),
    Transaction_Number VARCHAR(50) UNIQUE,
    Status ENUM('Success', 'Failed', 'Pending'),
    FOREIGN KEY (Application_ID) REFERENCES Application(Application_ID)
);

-- 9. Admit_Card
CREATE TABLE Admit_Card (
    Application_ID INT PRIMARY KEY,
    Exam_Roll INT UNIQUE NOT NULL,
    Date DATE,
    Time TIME,
    Center VARCHAR(100),
    Room VARCHAR(20),
    Shift VARCHAR(20),
    FOREIGN KEY (Application_ID) REFERENCES Application(Application_ID)
);

-- 10. Department
CREATE TABLE Department (
    Dept_ID INT AUTO_INCREMENT PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL,
    Unit ENUM('A', 'B', 'C', 'D'),
    Total_Seat INT NOT NULL
);

-- 11. Admission_Result
CREATE TABLE Admission_Result (
    Application_ID INT PRIMARY KEY,
    Merit INT NOT NULL,
    Total_Marks DECIMAL(5, 2),
    Status ENUM('Eligible', 'Not Eligible', 'Absent') DEFAULT 'Eligible',
    FOREIGN KEY (Application_ID) REFERENCES Application(Application_ID)
);

-- 12. Admission_Test_Marks
CREATE TABLE Admission_Test_Marks (
    Mark_ID INT AUTO_INCREMENT PRIMARY KEY,
    Application_ID INT NOT NULL,
    Subject_Name VARCHAR(50),
    Obtained_Marks DECIMAL(5, 2),
    FOREIGN KEY (Application_ID) REFERENCES Application(Application_ID)
);

-- 13. Subject_Choice
CREATE TABLE Subject_Choice (
    Choice_ID INT AUTO_INCREMENT PRIMARY KEY,
    Application_ID INT NOT NULL,
    Dept_ID INT NOT NULL,
    Priority_Rank INT NOT NULL,
    FOREIGN KEY (Application_ID) REFERENCES Application(Application_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID),
    UNIQUE (Application_ID, Priority_Rank),
    UNIQUE (Application_ID, Dept_ID)
);

-- 14. Subject_Choice_Result
CREATE TABLE Subject_Choice_Result (
    Result_ID INT AUTO_INCREMENT PRIMARY KEY,
    Application_ID INT NOT NULL,
    Allocated_Dept_ID INT DEFAULT NULL,
    Status ENUM('Allocated', 'Waiting', 'Quota_Waiting') DEFAULT 'Waiting',
    Migration_Status ENUM('ON', 'OFF') DEFAULT 'ON',
    FOREIGN KEY (Application_ID) REFERENCES Application(Application_ID),
    FOREIGN KEY (Allocated_Dept_ID) REFERENCES Department(Dept_ID)
);

-- 15. Allotment
CREATE TABLE Allotment (
    Allotment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Applicant_ID INT NOT NULL,
    Dept_ID INT NOT NULL,
    Roll VARCHAR(20),
    FOREIGN KEY (Applicant_ID) REFERENCES Applicant(Account_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- 16. Enrollment
CREATE TABLE Enrollment (
    Applicant_ID INT PRIMARY KEY,
    Dept_ID INT NOT NULL,
    SSC_Transcript BLOB,
    HSC_Transcript BLOB,
    Certificate BLOB,
    Testimonial BLOB,
    Payment_Status ENUM('Paid', 'Unpaid') DEFAULT 'Unpaid',
    FOREIGN KEY (Applicant_ID) REFERENCES Applicant(Account_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- 17. Student_Facilities
CREATE TABLE Student_Facilities (
    Class_Roll VARCHAR(20) PRIMARY KEY,
    Applicant_ID INT UNIQUE,
    Registration VARCHAR(50) UNIQUE,
    Edu_mail VARCHAR(100) UNIQUE,
    Hall VARCHAR(100),
    Health_Card VARCHAR(50) UNIQUE,
    FOREIGN KEY (Applicant_ID) REFERENCES Applicant(Account_ID)
);
