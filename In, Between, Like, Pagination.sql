SELECT * FROM students;

--select specific rows using IN keyword
SELECT * FROM students WHERE country IN('USA', 'Canada');

-- don't select specific rows using NOT IN keyword
SELECT * FROM students WHERE country NOT IN('USA', 'Canada');

-- select specific rows using BETWEEN keyword
SELECT * FROM students WHERE age BETWEEN 19 AND 22

-- select specific rows using BETWEEN keyword and sort by dob
SELECT * FROM students WHERE dob BETWEEN '2000-01-01' AND '2005-12-31' ORDER BY dob;

-- filter by first_name starting with 'A'
SELECT * FROM students WHERE first_name LIKE 'A%';

-- filter by first_name ending with 'h'
SELECT * FROM students WHERE first_name LIKE '%h';

-- three characters followed by 'c'
SELECT * FROM students WHERE first_name LIKE '___c%';

-- case insensitive search
SELECT * FROM students WHERE first_name ILIKE 'a%';

-- limit the number of rows returned
SELECT * FROM students LIMIT 5

-- skip the first 2 rows and return the next 5 rows
SELECT * FROM students LIMIT 5 OFFSET 2;

-- pagination example
SELECT * FROM students LIMIT 5 OFFSET 5*0;
SELECT * FROM students LIMIT 5 OFFSET 5*1;
SELECT * FROM students LIMIT 5 OFFSET 5*2;
