SET search_path to employee;

CREATE TABLE employees(
    emp_id serial primary key ,
    emp_name varchar(100),
    job_level INT,
    salary NUMERIC
);
INSERT INTO employees (emp_id, emp_name, job_level, salary) VALUES
                                                                (1, 'Nguyen Van A', 1, 8000000),
                                                                (2, 'Tran Thi B', 2, 10000000),
                                                                (3, 'Le Van C', 3, 12000000);

CREATE OR REPLACE PROCEDURE adjust_salary(
    p_emp_id INT,
    OUT p_new_salary NUMERIC
)
    LANGUAGE plpgsql
AS $$
    DECLARE v_job_level INT;
        v_salary NUMERIC;
BEGIN
    SELECT job_level, salary
    INTO v_job_level, v_salary
    FROM employees
    WHERE emp_id = p_emp_id;
    IF v_job_level = 1  THEN
        v_salary := v_salary*1.05;
    ELSIF v_job_level = 2 THEN
        v_salary := v_salary*1.10;
    ELSIF v_job_level = 3 THEN
        v_salary := v_salary*1.15;
    end if;

    UPDATE employees
        set salary = v_salary
        where emp_id = p_emp_id;

    p_new_salary := v_salary;
END;
$$;

call adjust_salary(3, p_new_salary := 1);
