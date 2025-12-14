
CREATE TABLE employee(
    id SERIAL PRIMARY KEY ,
    name varchar(100) NOT NULL ,
    department varchar(50),
    salary NUMERIC(10,2),
    bonus NUMERIC(10,2) DEFAULT 0
);

INSERT INTO employee(name, department, salary) VALUES
        ('Nguyen Van A', 'HR',4000),
        ('Tran Thi B', 'IT',6000),
        ('Le Van C', 'Finance',10500),
        ('Pham Thi D', 'IT',8000),
        ('Do Van E', 'HR',12000);

ALTER TABLE employee
    ADD COLUMN status TEXT;

CREATE OR REPLACE PROCEDURE update_employee_status (
    p_emp_id INT,
    OUT p_status TEXT
)
    LANGUAGE plpgsql
AS $$
DECLARE
    v_salary NUMERIC;
BEGIN
    SELECT salary
    INTO v_salary
    FROM employee
    WHERE id = p_emp_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Employee not found';
    END IF;

    IF v_salary < 5000 THEN
        p_status := 'Junior';
    ELSIF v_salary BETWEEN 5000 AND 10000 THEN
        p_status := 'Mid-level';
    ELSE
        p_status := 'Senior';
    END IF;

    UPDATE employee
    SET status = p_status
    WHERE id = p_emp_id;
END;
$$;

CALL update_employee_status(10,NULL);