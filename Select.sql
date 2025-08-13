CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT,
    grade CHAR(2),
    course VARCHAR(50),
    email VARCHAR(100),
    dob DATE,
    blood_group VARCHAR(5),
    country VARCHAR(50)
)

INSERT INTO students (first_name, last_name, age, grade, course, email, dob, blood_group, country)
VALUES
('Alice', 'Johnson', 20, 'A', 'Computer Science', 'alice.johnson@example.com', '2005-03-15', 'A+', 'USA'),
('Bob', 'Smith', 22, 'B', 'Mathematics', 'bob.smith@example.com', '2003-06-24', 'O-', 'Canada'),
('Charlie', 'Brown', 19, 'A', 'Physics', 'charlie.brown@example.com', '2006-01-10', 'B+', 'UK'),
('Diana', 'Lopez', 21, 'C', 'Chemistry', 'diana.lopez@example.com', '2004-09-12', 'AB+', 'Mexico'),
('Ethan', 'Wang', 23, 'B', 'Engineering', 'ethan.wang@example.com', '2002-11-30', 'O+', 'China'),
('Fatima', 'Ahmed', 20, 'A', 'Biology', 'fatima.ahmed@example.com', '2005-07-22', 'B-', 'Pakistan'),
('George', 'Kim', 18, 'A', 'Economics', 'george.kim@example.com', '2007-02-28', 'A-', 'South Korea'),
('Hannah', 'Miller', 22, 'B', 'English', 'hannah.miller@example.com', '2003-08-09', 'AB-', 'Germany');

-- select all columns
SELECT * FROM students;

-- select specific columns
SELECT email ,age FROM students;

-- show specific columns with alias
SELECT email as "Student Email",age FROM students;

-- sort by first_name in ascending order
SELECT * FROM students ORDER BY first_name ASC;

-- sort by age in descending order
SELECT * FROM students ORDER BY age DESC

-- show unique country
SELECT DISTINCT country FROM students;

-- filter by country
SELECT * FROM students WHERE country = 'USA'

-- filter by grade
SELECT * FROM students WHERE grade = 'A'

-- filter by grade and course
SELECT * FROM students WHERE grade = 'A' AND course = 'Physics';

-- filter by multiple countries students
SELECT * FROM students WHERE country = 'USA' OR country = 'Canada';

-- filter by multiple countries students and the age is 20
SELECT * FROM students WHERE (country = 'USA' OR country = 'Canada') AND age = 20;

-- filter by age greater than 20 
SELECT * FROM students WHERE age >20

-- filter by age less than or equal to 20
SELECT * FROM students WHERE age <= 20

-- filter by age not equal to 20
SELECT * FROM students WHERE age != 20

-- filter by country not equal to USA
SELECT * FROM students WHERE country <> 'USA'

-- select all students not from USA
SELECT * FROM students WHERE NOT country = 'USA';

-- filter by age greater than 20 and course is English
SELECT * FROM students WHERE age >20 AND course='English'

-- filter by email is null
SELECT * FROM students WHERE email IS NULL

-- filter by email is not null
SELECT * FROM students WHERE email IS NOT NULL

-- replace null email with 'No Email'
SELECT COALESCE(email, 'No Email') as "Email" FROM students 