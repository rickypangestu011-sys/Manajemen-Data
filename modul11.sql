SELECT table_name
FROM user_tables;

CREATE TABLE dept
    (deptno NUMBER(2),
        dname VARCHAR2(14),
        loc VARCHAR2(13));
        
select * from dept;

desc dept;

CREATE TABLE employees2 (employee_id NUMBER(6) CONSTRAINT emp2_id_pk PRIMARY KEY
                        ,first_name VARCHAR2(20)
                        ,last_name VARCHAR2(25) CONSTRAINT emp2_last_name_nn NOT NULL
                        ,email VARCHAR2(25) CONSTRAINT emp2_email_nn NOT NULL CONSTRAINT emp2_email_uk UNIQUE
                        ,phone_number VARCHAR2(20)
                        ,hire_date DATE CONSTRAINT emp2_hire_date_nn NOT NULL
                        ,job_id VARCHAR2(10) CONSTRAINT emp2_job_nn NOT NULL
                        ,salary NUMBER(8,2) CONSTRAINT emp2_salary_ck CHECK (salary>0)
                        ,commission_pct NUMBER(2,2)
                        ,manager_id NUMBER(6)
                        ,department_id NUMBER(4) CONSTRAINT emp2_dept_fk REFERENCES
                        departments(department_id));

select * from employees2;

DELETE from departments
WHERE department_id = 60;

CREATE TABLE dept80 AS
SELECT employee_id, last_name,
salary*12 ANNSAL,
hire_date
FROM employees
WHERE department_id = 80;

select * from dept80;   

ALTER TABLE dept80
ADD (job_id VARCHAR(9)); 

desc dept80;

ALTER TABLE dept80
MODIFY (last_name VARCHAR(30)); 

ALTER TABLE dept80
DROP COLUMN job_id;

RENAME dept80 TO detail_dept;

desc detail_dept;

DROP TABLE detail_dept;