SELECT * FROM employees;

-- Function examples
-- count the number of employees using a function
CREATE FUNCTION employee_count() 
RETURNS INT
LANGUAGE SQL
AS $$
    SELECT count(*) FROM employees;
$$;

SELECT employee_count();

-- delete an employee using a function
CREATE FUNCTION delete_employee() 
RETURNS void
LANGUAGE SQL
AS $$
    DELETE FROM employees WHERE employee_id=30;
$$;

SELECT delete_employee();

-- Delete an employee by ID using a function
CREATE or REPLACE FUNCTION delete_employee_by_id(emp_id INT) 
RETURNS void
LANGUAGE SQL
AS $$
    DELETE FROM employees WHERE employee_id = emp_id;
$$;

SELECT delete_employee_by_id(29);


--Procedure examples
-- create a procedure to remove an employee
CREATE PROCEDURE remove_employee()
LANGUAGE plpgsql
AS $$
    BEGIN
        DELETE FROM employees WHERE employee_id = 28;
    END;
$$;

CALL remove_employee();

-- create a procedure declaring the employee_id as a variable to remove an employee
CREATE PROCEDURE remove_employee_var()
LANGUAGE plpgsql
AS $$
    DECLARE
        emp_id INT
    BEGIN
        SELECT employee_id INTO emp_id FROM employees WHERE employee_id= 27;
        DELETE FROM employees WHERE employee_id = emp_id;
    END;
$$;

CALL remove_employee_var();


-- create a procedure to remove an employee by ID
CREATE PROCEDURE remove_employee_by_id(emp_id INT)
LANGUAGE plpgsql
AS $$
    BEGIN
        SELECT employee_id INTO emp_id FROM employees WHERE employee_id = emp_id;
        DELETE FROM employees WHERE employee_id = emp_id;

        RAISE NOTICE 'Employee with ID % has been removed.', emp_id;
    END;
$$;

CALL remove_employee_by_id(27);