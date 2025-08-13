-- create tables
CREATE Table "user"(
    id SERIAL PRIMARY KEY,
    username VARCHAR(25) NOT NULL
)

CREATE Table post(
    id SERIAL PRIMARY KEY,
    title VARCHAR(25) NOT NULL,
    user_id INTEGER REFERENCES "user"(id) NOT NULL
    -- user_id INTEGER REFERENCES "user"(id) ON DELETE CASCADE
    -- user_id INTEGER REFERENCES "user"(id) ON DELETE SET NULL
    -- user_id INTEGER REFERENCES "user"(id) ON DELETE SET DEFAULT DEFAULT 2
)

-- insert values into tables
INSERT INTO "user" (username) VALUES ('akash'),('batash'),('sagar'),('nodi');

INSERT INTO post (title, user_id) VALUES ('Post 1', 1), ('Post 2', 2), ('Post 3', 3), ('Post 4', 4);


-- ON Delete Restrict(Default)
DELETE FROM "user" WHERE id = 4;

-- ON DELETE CASCADE(if delete id 4, delete all posts with user_id 4)
DELETE FROM "user" WHERE id = 4;

-- ON DELETE SET NULL(if delete id 4, set user_id to NULL)
DELETE FROM "user" WHERE id = 4;

-- ON DELETE SET DEFAULT(if delete id 4, set user_id to default value 2)
DELETE FROM "user" WHERE id = 4;


-- Join tables
SELECT * FROM post JOIN "user" ON post.user_id = "user".id;

-- Join tables with specific columns
SELECT title, username FROM post JOIN "user" ON post.user_id = "user".id;

-- Join tables with alias
SELECT title, username FROM post as p JOIN "user" as u ON p.user_id = u.id;

-- Left Join tables
SELECT * FROM post LEFT JOIN "user" ON post.user_id = "user".id;

-- Right Join tables
SELECT * FROM post RIGHT JOIN "user" ON post.user_id = "user".id;

-- Full Join tables
SELECT * FROM post FULL JOIN "user" ON post.user_id = "user".id;

-- Cross Join tables
SELECT * FROM post CROSS JOIN "user"

-- Natural Join tables
SELECT * FROM post NATURAL JOIN "user"