-- Drop and recreate database
DROP DATABASE IF EXISTS Univeristy_Admission;   
CREATE DATABASE Univeristy_Admission;
USE Univeristy_Admission;

-- Account Table
CREATE TABLE Account (
    Applicant_ID INT AUTO_INCREMENT PRIMARY KEY,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL
);

-- Set AUTO_INCREMENT to start from 20250001
ALTER TABLE Account AUTO_INCREMENT = 20250001;

-- Applicant Table
CREATE TABLE Applicant (
    Applicant_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Date_of_Birth DATE NOT NULL,
    Nickname VARCHAR(100),
    Nationality VARCHAR(50),
    Religion VARCHAR(50),
    Place_of_Birth VARCHAR(50),
    Blood_Group ENUM('A+','B+','O+','AB+','A-','B-','O-','AB-'),
    Gender ENUM('Male', 'Female'),
    Marital_Status ENUM('Married','Unmarried'),
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Parents Information
CREATE TABLE Parents_Information (
    Applicant_ID INT PRIMARY KEY,
    Fathers_Name VARCHAR(100) NOT NULL,
    Mothers_Name VARCHAR(100) NOT NULL,
    Parents_Phone VARCHAR(20) NOT NULL,
    Mothers_Occupation VARCHAR(100),
    Fathers_Occupation VARCHAR(100),
    Local_Guardian VARCHAR(100),
    Local_Guardian_Phone VARCHAR(20),
    Father_Monthly_Income DECIMAL(10,2),
    Mother_Monthly_Income DECIMAL(10,2),
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Address
CREATE TABLE Address (
    Applicant_ID INT PRIMARY KEY,
    Present_Address_Road_NO VARCHAR(20),
    Present_Address_Village_Name VARCHAR(100),
    Present_Address_Postal_Code VARCHAR(10),
    Present_Address_District VARCHAR(50),
    Present_Address_Division VARCHAR(50),
    Permanent_Address_Road_NO VARCHAR(20),
    Permanent_Address_Village_Name VARCHAR(100),
    Permanent_Address_Postal_Code VARCHAR(10),
    Permanent_Address_District VARCHAR(50),
    Permanent_Address_Division VARCHAR(50),
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Academic Information
CREATE TABLE Academic_Information (
    Applicant_ID INT PRIMARY KEY,
    SSC_GPA FLOAT NOT NULL,
    SSC_Board ENUM('Dhaka','Chattogram','Rajshahi','Khulna','Barisal','Sylhet','Dinajpur','Mymensingh'),
    SSC_Year INT,
    SSC_Roll VARCHAR(20) NOT NULL,
    SSC_Reg VARCHAR(20) NOT NULL,
    SSC_Group ENUM('Science','Commerce','Humanities') NOT NULL,
    HSC_GPA FLOAT NOT NULL,
    HSC_Board ENUM('Dhaka','Chattogram','Rajshahi','Khulna','Barisal','Sylhet','Dinajpur','Mymensingh'),
    HSC_Year INT,
    HSC_Roll VARCHAR(20) NOT NULL,
    HSC_Reg VARCHAR(20) NOT NULL,
    HSC_Group ENUM('Science','Commerce','Humanities') NOT NULL,
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Application
CREATE TABLE Application (
    Applicant_ID INT PRIMARY KEY,
    Unit ENUM('A','B','C','D','E') NOT NULL,
    Payment_Method ENUM('bKash', 'Nagad', 'Rocket', 'Bank') NOT NULL,
    Payment_Status ENUM('Paid', 'Unpaid') NOT NULL,
    Question_Language ENUM('Bangla', 'English') NOT NULL,
    Left_Handed ENUM('Yes', 'No'),
    Disability ENUM('Yes', 'No'),
    Exam_Center ENUM('Dhaka', 'Rajshahi', 'Chattogram') NOT NULL,
    Application_Date DATE DEFAULT (CURRENT_DATE),
    Quota ENUM('None', 'Freedom Fighter', 'Tribal', 'Disabled') DEFAULT 'None',
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Payment
CREATE TABLE Payment (
    Applicant_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Payment_Method VARCHAR(20) NOT NULL,
    Payment_Amount DECIMAL(10,2) NOT NULL,
    Payment_Number VARCHAR(30),
    Transaction_ID VARCHAR(50) PRIMARY KEY,
    Payment_Status ENUM('Paid','Unpaid') NOT NULL,
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Admit Card
CREATE TABLE Admit_Card (
    Applicant_ID INT PRIMARY KEY,
    Exam_Roll INT NOT NULL UNIQUE AUTO_INCREMENT,
    Exam_Date DATE NOT NULL,
    Exam_Time TIME NOT NULL,
    Center ENUM('Dhaka','Chattogram','Rajshahi') NOT NULL,
    Room VARCHAR(20) NOT NULL,
    Shift ENUM('1st', '2nd', '3rd','4th','5th','6th') NOT NULL,
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Result
CREATE TABLE Result (
    Applicant_ID INT PRIMARY KEY,
    Merit INT NOT NULL,
    Marks FLOAT NOT NULL,
    Status ENUM('Passed', 'Failed', 'Waiting') NOT NULL,
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Subject Choice
CREATE TABLE Subject_Choice (
    Applicant_ID INT PRIMARY KEY,
    First_Choice  ENUM('CSE','IIT','MATH','STAT','PHY','CHEM'),
    Second_Choice ENUM('CSE','IIT','MATH','STAT','PHY','CHEM'),
    Third_Choice  ENUM('CSE','IIT','MATH','STAT','PHY','CHEM'),
    Fourth_Choice ENUM('CSE','IIT','MATH','STAT','PHY','CHEM'),
    Fifth_Choice  ENUM('CSE','IIT','MATH','STAT','PHY','CHEM'),
    Sixth_Choice  ENUM('CSE','IIT','MATH','STAT','PHY','CHEM'),
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Subject Choice Result
CREATE TABLE Subject_Choice_Result (
    Applicant_ID INT PRIMARY KEY,
    Allotted_Department VARCHAR(100) NOT NULL,
    Status ENUM('Eligible', 'Waiting') NOT NULL,
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Enrollment
CREATE TABLE Enrollment (
    Applicant_ID INT PRIMARY KEY,
    Password VARCHAR(255) NOT NULL,
    Payment_Method ENUM('bKash', 'Nagad', 'Rocket', 'Bank') NOT NULL,
    Migration ENUM('ON', 'OFF') NOT NULL,
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

-- Student Facilities
CREATE TABLE Student_Facilities (
    Class_Roll INT AUTO_INCREMENT PRIMARY KEY,
    Applicant_ID INT NOT NULL UNIQUE,
    Registration_Number INT UNIQUE NOT NULL,
    Education_Mail VARCHAR(60) UNIQUE NOT NULL,
    Hall VARCHAR(80) NOT NULL,
    Health_Card VARCHAR(50) NOT NULL,
    FOREIGN KEY (Applicant_ID) REFERENCES Account(Applicant_ID)
);

