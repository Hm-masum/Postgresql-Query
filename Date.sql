CREATE TABLE timeZ(ts TIMESTAMP without time zone,tsz TIMESTAMP with time zone)

INSERT INTO timeZ VALUES('2024-01-12 10:45:00','2024-01-12 10:45:00')

SELECT * FROM timeZ;

-- show current time zone
SHOW timezone

-- show current date and time
SELECT now()

-- Show current date
SELECT CURRENT_DATE

-- Show current date
SELECT now()::date;

-- Show current time
SELECT now()::time;

-- Formatting date
SELECT to_char(now(),'yyyy/mm/dd')

-- INTERVAL date
SELECT CURRENT_DATE - INTERVAL '1 year' 

-- age calculation
SELECT age(CURRENT_DATE, '2002-01-26') 

-- calculate age of students
SELECT *, age(CURRENT_DATE, dob) AS "Age" FROM students;

-- Extracting from date
SELECT extract(year from '2024-01-25'::date);
SELECT extract(month from '2024-01-25'::date);
SELECT extract(day from '2024-01-25'::date)




