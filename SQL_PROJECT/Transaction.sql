-- Step 1: Start a transaction
START TRANSACTION;

-- Step 2: Update a student's age
UPDATE Students SET Age = 22 WHERE StudentID = 101;

-- Step 3: Create a savepoint
SAVEPOINT before_delete;

-- Step 4: Delete an enrollment temporarily
DELETE FROM Enrollments WHERE EnrollID = 1;

-- Step 5: Rollback only to the savepoint (undo delete, keep age update)
ROLLBACK TO before_delete;

-- Step 6: Commit the transaction (finalize changes)
COMMIT;
