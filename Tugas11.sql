create table dept1 (id number(7) constraint dept1_id_pk primary key,
                    name varchar2(25));

desc dept1;
------
select * from dept1;

insert into dept1 (id, name)
select department_id, department_name
from departments;

select * from dept1;
------
create table emp1 (id number(7)constraint emp1_id_pk primary key,
                    last_name varchar2(25),
                    first_name varchar2(26),
                    dept_id number(7),
                    constraint emp1_dept_fk
                        foreign key (dept_id)
                        references dept1(id));

desc emp1;
---------
desc emp1;

alter table emp1
modify (first_name varchar2(50));

desc emp1;
---------
create table emp2 (id,first_name,last_name,salary,dept_id)
as select employee_id,first_name,last_name,salary,department_id
from employees;

desc emp2;
select * from emp2;
-----
drop table emp1;

desc emp1;
------
rename emp2 to staff;

desc staff;
-------
desc staff;

alter table staff
drop column first_name;

desc staff;
------
desc employees2;
------
create table departments2 (
    department_id number(10)
        constraint dept2_id_pk primary key,
    department_name varchar2(30)
        constraint dept2_name_nn not null,
    manager_id number(10)
        constraint dept2_manager_nn not null,
    location_id number(10)
        constraint dept2_location_nn not null,
    constraint dept2_manager_fk
        foreign key (manager_id)
        references employees2(employee_id));

desc departments2;
--------
desc employees2;

drop table employees2;

desc employees2;
-------
desc departments2;

drop table departments2;

desc departments2;
-------
desc employees2;

drop table employees2;

desc employees2;
