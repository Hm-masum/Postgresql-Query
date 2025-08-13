SELECT * FROM students 

-- update a student email
UPDATE students SET email = 'johnson.alice@email.com' WHERE student_id = 10;

-- update a student email and age
UPDATE students SET email = 'bob@email.com',age = 30 WHERE student_id = 10;

-- delete a student where grade B
DELETE FROM students WHERE grade = 'B'

-- delete a student where grade B and country USA
DELETE FROM students WHERE grade = 'B' AND country = 'USA'

