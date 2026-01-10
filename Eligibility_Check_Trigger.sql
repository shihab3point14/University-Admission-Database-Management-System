-- 1. ELIGIBILITY CHECK TRIGGER
DROP TRIGGER IF EXISTS check_unit_eligibility;
CREATE TRIGGER check_unit_eligibility
BEFORE INSERT ON Application
FOR EACH ROW
BEGIN
    DECLARE ssc_gpa DECIMAL(3,2);
    DECLARE hsc_gpa DECIMAL(3,2);
    DECLARE hsc_group VARCHAR(20);

    -- Fetch Data
    SELECT GPA INTO ssc_gpa FROM Academic_Information 
    WHERE Applicant_ID = NEW.Applicant_ID AND Exam_Level = 'SSC' LIMIT 1;

    SELECT GPA, `Group` INTO hsc_gpa, hsc_group FROM Academic_Information 
    WHERE Applicant_ID = NEW.Applicant_ID AND Exam_Level = 'HSC' LIMIT 1;

    -- Unit A & D Rule (Science + GPA 4.5)
    IF NEW.Unit IN ('A', 'D') THEN
        IF (hsc_group != 'Science') OR (ssc_gpa < 4.50) OR (hsc_gpa < 4.50) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Eligibility Failed: Unit A/D requires Science group and GPA 4.50+';
        END IF;
    END IF;

    -- Unit B Rule (Any + GPA 3.5)
    IF NEW.Unit = 'B' THEN
        IF (ssc_gpa < 3.50) OR (hsc_gpa < 3.50) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Eligibility Failed: Unit B requires GPA 3.50+';
        END IF;
    END IF;

    -- Unit C Rule (Sci/Comm + GPA 4.0)
    IF NEW.Unit = 'C' THEN
        IF (hsc_group NOT IN ('Science', 'Business Studies', 'Commerce')) OR (ssc_gpa < 4.00) OR (hsc_gpa < 4.00) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Eligibility Failed: Unit C requires Science/Commerce and GPA 4.00+';
        END IF;
    END IF;
END;
