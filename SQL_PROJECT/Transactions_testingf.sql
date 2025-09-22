-- Before transaction
SELECT * FROM Students WHERE StudentID = 101;
SELECT * FROM Enrollments WHERE EnrollID = 1;

-- Run the transaction code

-- After transaction
SELECT * FROM Students WHERE StudentID = 101;   -- Age updated
SELECT * FROM Enrollments WHERE EnrollID = 1;   -- Still exists (rollback restored it)
