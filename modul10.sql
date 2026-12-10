CREATE TABLE copy_employees AS SELECT * FROM employees;
CREATE TABLE copy_departments AS SELECT * FROM departments;

select * from copy_employees;
select * from copy_departments;

describe copy_employees;
describe copy_departments;

INSERT INTO COPY_DEPARTMENTS(department_id, department_name, manager_id, location_id)
VALUES (70, 'Public Relations' , 100, 1700);

INSERT INTO COPY_DEPARTMENTS
VALUES (65, 'Marketing', 110, 1600);

INSERT INTO COPY_DEPARTMENTS(department_id, department_name)
VALUES (30, 'Purchasing');

INSERT INTO COPY_DEPARTMENTS
VALUES (100, 'Finance',NULL,NULL);

select * from copy_departments;

INSERT INTO COPY_EMPLOYEES(employee_id,first_name, last_name, email, phone_number,
                            hire_date, job_id, salary, commission_pct, manager_id,
                            department_id)
VALUES (113,'Louis', 'Popp','LPOPP', '515.124.4567',SYSDATE, 'AC_ACCOUNT', 6900,
        NULL, 205, 100);

INSERT INTO COPY_EMPLOYEES(employee_id,first_name, last_name, email, phone_number,
                            hire_date, job_id, salary, commission_pct, manager_id,
                            department_id)
VALUES (035,'Alexander', 'Ricky','LPOPP', '081212574566',SYSDATE, 'IT_PROG', 6900,
        NULL, 205, 100);
        
select * from copy_employees;

CREATE TABLE SALES_REPS (id_name NUMBER(6), name VARCHAR2(25), salary NUMBER(8,2),commission_pct NUMBER(2,2));

select * from sales_reps;

INSERT INTO SALES_REPS(id_name, name, salary, commission_pct)
SELECT employee_id, last_name, salary, commission_pct
FROM employees
WHERE job_id LIKE '%REP%';

UPDATE copy_employees
SET department_id = 70
WHERE employee_id = 113;

UPDATE copy_employees
SET job_id = 'Manager_IT'
WHERE employee_id = 035;

UPDATE copy_employees
SET department_id = 110;

UPDATE copy_employees 
    SET job_id = (SELECT job_id
        FROM copy_employees
        WHERE employee_id = 205), 
    salary = (SELECT salary
        FROM copy_employees
        WHERE employee_id = 205)
WHERE employee_id = 114;

DELETE FROM copy_employees
WHERE employee_id = 114;

DELETE FROM copy_employees
WHERE job_id in
 (SELECT JOB_ID
 FROM copy_employees
 WHERE job_id LIKE 'IT_PROG');
 
 DELETE FROM copy_employees
WHERE department_id =
 (SELECT department_id
 FROM departments
 WHERE department_name LIKE '%Public%');

select * from copy_employees;