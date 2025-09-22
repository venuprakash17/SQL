-- Insert up to 5 enrollments for student 101 (works fine)
INSERT INTO Enrollments VALUES (3, 101, 302, '1');
INSERT INTO Enrollments VALUES (4, 101, 303, '2');
INSERT INTO Enrollments VALUES (5, 101, 304, '1');
INSERT INTO Enrollments VALUES (6, 101, 305, '1');
INSERT INTO Enrollments VALUES (7, 101, 306, '2');

-- Try a 6th enrollment for same student (should fail with trigger error)
INSERT INTO Enrollments VALUES (8, 101, 307, '1');

