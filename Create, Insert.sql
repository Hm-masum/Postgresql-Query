-- Create Database
CREATE DATABASE ph

-- Create table
CREATE TABLE person (
person_id SERIAL,
first_name VARCHAR(50),
last_name VARCHAR(50),
age INTEGER,
is_active BOOLEAN,
dob DATE
)

-- Rename table name
ALTER Table person RENAME to "user"

-- Delete table
DROP TABLE "user"

-- Create table with constraints
CREATE TABLE person2(
 id serial,
 user_name VARCHAR(20) Not NULL UNIQUE,
 age INTEGER CHECK (age >= 18),
 PRIMARY KEY(id)
)

CREATE TABLE person3(
 id serial,
 user_name VARCHAR(20) Not NULL,
 age INTEGER CHECK (age >= 18),
 PRIMARY KEY(id),
 UNIQUE(user_name,age)
)

-- Insert data into table
INSERT INTO person (id,user_name,age) VALUES(2,'rakib',19);
INSERT INTO person (id,user_name,age) VALUES(3,'rohim',19),(4,'sakib',19);
INSERT INTO person VALUES(5,'sahad',19),(6,'akbor',19);
