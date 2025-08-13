SELECT * FROM person;

-- Column added
ALTER TABLE person ADD COLUMN email VARCHAR(100) DEFAULT 'user@gmail.com' NOT NULL;

-- Column removed
ALTER TABLE person DROP COLUMN email

-- column rename
ALTER TABLE person RENAME COLUMN age to user_age

-- change column type
ALTER TABLE person ALTER COLUMN user_name TYPE VARCHAR(50) 

-- change constraint
ALTER TABLE person ALTER COLUMN user_age SET NOT NULL;

-- remove constraint
ALTER TABLE person ALTER COLUMN user_age DROP NOT NULL;

-- Add constraint
ALTER TABLE person ADD CONSTRAINT unique_person_user_age UNIQUE (user_age);

-- drop constraint
ALTER TABLE person DROP CONSTRAINT unique_person_user_age;

-- remove all data from table
TRUNCATE TABLE person