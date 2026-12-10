create table my_employees (
    id number(4)
    constraint emp_id_pk primary key,
    first_name varchar2(20),
    last_name varchar2(25),
    userid varchar2(8),
    salary number(8,2)
);
----
desc my_employees;
----

select * from my_employees;

insert into my_employees
values (1, 'Ralph', 'Patel', 'rpatel', 895);

select * from my_employees;
---

select * from my_employees;

insert into my_employees (id, last_name, first_name, userid, salary)
values (2, 'Dance', 'Betty', 'bdance', 860);

select * from my_employees;
---

select * from my_employees;

insert into my_employees (id, last_name, first_name, userid, salary)
values (3, 'Biri', 'Ben', 'bbiri', 1100);

insert into my_employees (id, last_name, first_name, userid, salary)
values (4, 'Newman', 'Chad', 'cnewman', 750);

insert into my_employees (id, last_name, first_name, userid, salary)
values (5, 'Ropeburn', 'Audrey', 'aropebur', 1550);

select * from my_employees;
----

select * from my_employees;

update my_employees
set last_name = 'Drexler',
    salary = (select salary
              from employees
              where employee_id = 120)
where id = 3;

select * from my_employees;
----

select * from my_employees;

update my_employees
set salary = 1000
where salary < 900;

select * from my_employees;
----

select * from my_employees;

delete from my_employees
where first_name = 'Betty'
and last_name = 'Dance';

select * from my_employees;
