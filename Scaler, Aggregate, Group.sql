-- scalar function
-- show first_name in upper case
SELECT upper(first_name) as "FIRST_NAME", * FROM students;

-- show concatenated first_name and last_name
SELECT concat(first_name, ' ', last_name) FROM students;

-- length of first_name
SELECT length(first_name) FROM students;


-- Aggregate function
-- average age of students
SELECT avg(age) FROM students;

-- maximum age of student
SELECT max(age) FROM students;

-- minimum age of student
SELECT min(age) FROM students;

-- Sum of all ages of students
SELECT sum(age) FROM students;

-- Count of all students
SELECT count(*) FROM students;

-- maximum length of first_name
SELECT max(length(first_name)) FROM students


-- Grouping
-- Group by country
SELECT country,count(*) FROM students GROUP BY country;
SELECT country,count(*),avg(age) FROM students GROUP BY country;

-- filter groups using HAVING to show only countries with avg age above 22
SELECT country ,avg(age) FROM students GROUP BY country HAVING avg(age) > 22;

-- count  students born in each year
SELECT extract(year from dob) as "Birth Year",count(*) from students GROUP BY "Birth Year";

