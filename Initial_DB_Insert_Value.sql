-- Now insert into other tables using the auto-generated IDs (20250001 to 20250010)
INSERT INTO Applicant VALUES
(20250001, 'Tanvir Alam Shihab', '2002-05-10', 'Shihab', 'Bangladeshi', 'Islam', 'Dhaka', 'A+', 'Male', 'Unmarried'),
(20250002, 'K.M. Taskif Bin Parves', '2003-02-12', 'Taskif', 'Bangladeshi', 'Islam', 'Comilla', 'B+', 'Male', 'Unmarried'),
(20250003, 'Nur Mohammad', '2003-01-15', 'Nur', 'Bangladeshi', 'Islam', 'Rangpur', 'O-', 'Male', 'Unmarried'),
(20250004, 'Soumitra Saha', '2002-12-01', 'Soumitra', 'Bangladeshi', 'Hindu', 'Kushtia', 'AB+', 'Male', 'Unmarried'),
(20250005, 'Murad Hossain Rohan', '2001-03-03', 'Rohan', 'Bangladeshi', 'Islam', 'Barishal', 'A-', 'Male', 'Unmarried'),
(20250006, 'Kazi Sabrina Islam Meem', '2003-07-07', 'Sabrina', 'Bangladeshi', 'Islam', 'Khulna', 'B-', 'Female', 'Unmarried'),
(20250007, 'Sukanya Dutta Pushpa', '2002-11-11', 'Pushpa', 'Bangladeshi', 'Hindu', 'Sylhet', 'O+', 'Female', 'Unmarried'),
(20250008, 'Sania Najmim Diya', '2003-02-22', 'Diya', 'Bangladeshi', 'Islam', 'Comilla', 'AB-', 'Female', 'Unmarried'),
(20250009, 'Twaha Rahman', '2001-09-09', 'Twaha', 'Bangladeshi', 'Islam', 'Mymensingh', 'A+', 'Male', 'Unmarried'),
(20250010, 'Anindya Saha', '2002-04-04', 'Anindya', 'Bangladeshi', 'Hindu', 'Narsingdi', 'B+', 'Male', 'Unmarried');

INSERT INTO Parents_Information VALUES
(20250001, 'Jack', 'Ayesha', '01700000001', 'Teacher', 'Engineer', 'Uncle', '01700000011', 30000.00, 25000.00),
(20250002, 'Tanvir', 'Fatema', '01700000002', 'Driver', 'Shopkeeper', 'Aunty', '01700000012', 25000.00, 18000.00),
(20250003, 'Karim', 'Salma', '01700000003', 'Officer', 'Nurse', 'Uncle', '01700000013', 27000.00, 26000.00),
(20250004, 'Taj', 'Mita', '01700000004', 'Businessman', 'Housewife', 'Uncle', '01700000014', 35000.00, 20000.00),
(20250005, 'Kadir', 'Shirin', '01700000005', 'Security', 'Clerk', 'Aunty', '01700000015', 22000.00, 24000.00),
(20250006, 'Sahin', 'Maya', '01700000006', 'Officer', 'Teacher', 'Uncle', '01700000016', 30000.00, 29000.00),
(20250007, 'Panda', 'Purba', '01700000007', 'Electrician', 'Nurse', 'Uncle', '01700000017', 25000.00, 26000.00),
(20250008, 'Najmim', 'Shanta', '01700000008', 'Plumber', 'Homemaker', 'Aunty', '01700000018', 20000.00, 19000.00),
(20250009, 'Raisul', 'Fateha', '01700000009', 'Businessman', 'Principal', 'Uncle', '01700000019', 40000.00, 35000.00),
(20250010, 'Sajib', 'Mili', '01700000010', 'Farmer', 'Seamstress', 'Uncle', '01700000020', 18000.00, 15000.00);

INSERT INTO Address VALUES
(20250001, '12/A', 'Shahbagh', '1205', 'Dhaka', 'Dhaka', '34/B', 'Narayanganj', '1420', 'Narayanganj', 'Dhaka'),
(20250002, '45', 'Halishahar', '4100', 'Chattogram', 'Chattogram', '12/3', 'Feni', '3900', 'Feni', 'Chattogram'),
(20250003, '3A', 'Bogra Sadar', '5800', 'Bogra', 'Rajshahi', '10B', 'Naogaon', '6500', 'Naogaon', 'Rajshahi'),
(20250004, '7/2', 'Sreemangal', '3210', 'Moulvibazar', 'Sylhet', '15', 'Habiganj', '3300', 'Habiganj', 'Sylhet'),
(20250005, '88', 'Mirpur DOHS', '1216', 'Dhaka', 'Dhaka', '120', 'Cumilla', '3500', 'Cumilla', 'Chattogram'),
(20250006, '101', 'Kushtia Bazar', '7000', 'Kushtia', 'Khulna', '55/A', 'Jashore Town', '7400', 'Jashore', 'Khulna'),
(20250007, '22B', 'Rajshahi City', '6200', 'Rajshahi', 'Rajshahi', '90/1', 'Pabna', '6600', 'Pabna', 'Rajshahi'),
(20250008, '13A', 'Sylhet Sadar', '3100', 'Sylhet', 'Sylhet', '45/2', 'Sunamganj', '3000', 'Sunamganj', 'Sylhet'),
(20250009, '66', 'Barisal Town', '8200', 'Barisal', 'Barisal', '99', 'Bhola', '8300', 'Bhola', 'Barisal'),
(20250010, '28C', 'Khulna City', '9100', 'Khulna', 'Khulna', '110A', 'Bagerhat', '9300', 'Bagerhat', 'Khulna');

INSERT INTO Academic_Information (
    Applicant_ID, SSC_GPA, SSC_Board, SSC_Year, SSC_Roll, SSC_Reg, SSC_Group,
    HSC_GPA, HSC_Board, HSC_Year, HSC_Roll, HSC_Reg, HSC_Group
) VALUES
(20250001, 5.00, 'Dhaka',      2019, '123456', '789012', 'Science', 5.00, 'Dhaka',      2021, '789012', '345678', 'Science'),
(20250002, 4.89, 'Chattogram', 2018, '234567', '890123', 'Science', 5.00, 'Chattogram', 2020, '890123', '456789', 'Science'),
(20250003, 4.75, 'Rajshahi',   2019, '345678', '901234', 'Science', 4.90, 'Rajshahi',   2021, '901234', '567890', 'Science'),
(20250004, 5.00, 'Khulna',     2018, '456789', '012345', 'Science', 4.95, 'Khulna',     2020, '012345', '678901', 'Science'),  
(20250005, 4.80, 'Barisal',    2019, '567890', '123456', 'Science', 5.00, 'Barisal',    2021, '123456', '789012', 'Science'),
(20250006, 5.00, 'Khulna',     2018, '678901', '234567', 'Science', 5.00, 'Khulna',     2020, '234567', '890123', 'Science'),
(20250007, 4.70, 'Sylhet',     2019, '789012', '345678', 'Science', 4.85, 'Sylhet',     2021, '345678', '901234', 'Science'),
(20250008, 5.00, 'Chattogram',    2018, '890123', '456789', 'Science', 5.00, 'Chattogram', 2020, '456789', '012345', 'Science'), 
(20250009, 4.92, 'Mymensingh', 2019, '901234', '567890', 'Science', 5.00, 'Mymensingh', 2021, '567890', '123456', 'Science'),
(20250010, 5.00, 'Dinajpur',   2018, '012345', '678901', 'Science', 4.95, 'Dinajpur',   2020, '678901', '234567', 'Science');

INSERT INTO Application (Applicant_ID, Unit, Payment_Method, Payment_Status, Question_Language, Left_Handed, Disability, Exam_Center, Quota) VALUES
(20250001, 'A', 'bKash', 'Paid', 'English', 'No', 'No', 'Dhaka', 'None'),
(20250002, 'B', 'Nagad', 'Paid', 'Bangla', 'Yes', 'No', 'Chattogram', 'Freedom Fighter'),
(20250003, 'C', 'Rocket', 'Paid', 'English', 'No', 'No', 'Rajshahi', 'Tribal'),
(20250004, 'A', 'Bank', 'Paid', 'Bangla', 'No', 'No', 'Dhaka', 'None'),
(20250005, 'B', 'bKash', 'Paid', 'English', 'No', 'Yes', 'Dhaka', 'Disabled'),
(20250006, 'C', 'Nagad', 'Paid', 'Bangla', 'No', 'No', 'Rajshahi', 'None'),
(20250007, 'A', 'Rocket', 'Paid', 'English', 'No', 'No', 'Chattogram', 'Tribal'),
(20250008, 'B', 'Bank', 'Paid', 'Bangla', 'No', 'No', 'Dhaka', 'None'),
(20250009, 'C', 'bKash', 'Paid', 'English', 'Yes', 'No', 'Rajshahi', 'None'),
(20250010, 'A', 'Nagad', 'Paid', 'Bangla', 'No', 'No', 'Dhaka', 'Freedom Fighter');

INSERT INTO Admit_Card (Applicant_ID, Exam_Date, Exam_Time, Center, Room, Shift) VALUES
(20250001, '2025-02-01', '10:00:00', 'Dhaka', '101', '1st'),
(20250002, '2025-02-01', '10:00:00', 'Chattogram', '101', '2nd'),
(20250003, '2025-02-01', '10:00:00', 'Rajshahi', '102', '1st'),
(20250004, '2025-02-01', '10:00:00', 'Dhaka', '102', '3rd'),
(20250005, '2025-02-01', '10:00:00', 'Dhaka', '103', '1st'),
(20250006, '2025-02-01', '10:00:00', 'Rajshahi', '103', '2nd'),
(20250007, '2025-02-01', '10:00:00', 'Chattogram', '104', '1st'),
(20250008, '2025-02-01', '10:00:00', 'Dhaka', '104', '3rd'),
(20250009, '2025-02-01', '10:00:00', 'Rajshahi', '105', '2nd'),
(20250010, '2025-02-01', '10:00:00', 'Dhaka', '105', '1st');

INSERT INTO Result (Applicant_ID, Merit, Marks, Status) VALUES
(20250001, 1, 85.50, 'Passed'),
(20250002, 2, 82.00, 'Passed'),
(20250003, 3, 80.75, 'Passed'),
(20250004, 4, 79.00, 'Passed'),
(20250005, 5, 78.50, 'Passed'),
(20250006, 6, 77.00, 'Passed'),
(20250007, 7, 75.25, 'Passed'),
(20250008, 8, 74.00, 'Passed'),
(20250009, 9, 73.50, 'Passed'),
(20250010, 10, 72.00, 'Passed');

INSERT INTO Student_Facilities (Applicant_ID, Registration_Number, Education_Mail, Hall, Health_Card) VALUES
(20250001, 1001, 'shihab@edu.test', 'Bijoy Hall', 'HC001'),
(20250002, 1002, 'taskif@edu.test', 'Surjo Sen Hall', 'HC002'),
(20250003, 1003, 'nur@edu.test', 'Shaheed Salam Hall', 'HC003'),
(20250004, 1004, 'soumitra@edu.test', 'Kabi Jasimuddin Hall', 'HC004'),
(20250005, 1005, 'rohan@edu.test', 'Bangabandhu Hall', 'HC005'),
(20250006, 1006, 'sabrina@edu.test', 'Rokeya Hall', 'HC006'),
(20250007, 1007, 'pushpa@edu.test', 'Pritilata Hall', 'HC007'),
(20250008, 1008, 'diya@edu.test', 'Sufia Kamal Hall', 'HC008'),
(20250009, 1009, 'twaha@edu.test', 'Mowlana Bhashani Hall', 'HC009'),
(20250010, 1010, 'anindya@edu.test', 'Shaheed Rafiq Hall', 'HC010');