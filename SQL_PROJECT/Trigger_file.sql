-- Step 1: Change the delimiter (so MySQL doesn't stop at ; inside the trigger)
DELIMITER //

-- Step 2: Create a trigger that fires before inserting into Enrollments
CREATE TRIGGER limit_enrollments
BEFORE INSERT ON Enrollments
FOR EACH ROW
BEGIN
    -- Declare a variable to hold the count of enrollments for this student
    DECLARE cnt INT;

    -- Step 3: Count how many courses this student is already enrolled in
    SELECT COUNT(*) INTO cnt 
    FROM Enrollments 
    WHERE StudentID = NEW.StudentID;

    -- Step 4: If count >= 5, block the insertion with an error message
    IF cnt >= 5 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student cannot enroll in more than 5 courses';
    END IF;
END;
//

-- Step 5: Reset the delimiter back to normal
DELIMITER ;