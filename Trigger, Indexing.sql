CREATE Table my_users(
    user_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
)

CREATE Table deleted_users_audit(
    deleted_name VARCHAR(50) NOT NULL,
    deleteAt TIMESTAMP
);

INSERT INTO my_users VALUES ('sakina','sakina@gmail.com'),('jorina','jorina@gmail.com')

SELECT * FROM my_users;
SELECT * FROM deleted_users_audit;


-- TRIGGER Function
CREATE or REPLACE FUNCTION save_deleted_user()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
    BEGIN
        INSERT INTO deleted_users_audit VALUES (OLD.user_name, NOW());
        RAISE NOTICE 'USER DELETED SUCCESSFULLY';
        RETURN OLD;
    END
$$

CREATE or REPLACE TRIGGER save_deleted_user_trigger
BEFORE DELETE
ON my_users
FOR EACH ROW
EXECUTE FUNCTION save_deleted_user();

DELETE FROM my_users WHERE user_name = 'sakina';


-- Indexing example
CREATE INDEX idx_employees_last_name
on employees (last_name)