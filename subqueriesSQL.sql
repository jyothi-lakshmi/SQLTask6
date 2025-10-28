select * from employees_table;
select * from department;
select * from salary;

-- Subquery using IN
select * from employees_table where e_id in
(select e_id from salary where salary >= 50000);

-- Subquery using NOT IN
select * from employees_table where e_id not in
(select e_id from salary where salary >= 50000);


-- SUBQUERY IN SELECT STATEMENT
select e_id,salary,(select avg(salary) from salary) as Average_salary from salary;


-- SUBQUERY Inside from
select * from (select fullname,age,gender,location from employees_table where location="banglore")as derived_employees_table;


-- subquery in where statement with '='
select * from employees_table where d_id =(select d_id from department where d_id=1);



-- subquery in where statement with '>'
select e_id,salary from salary where salary > (select avg(salary) from salary);



-- Using NOT EXISTS
select fullname, age,gender,location from employees_table where not exists(select * from department where employees_table.d_id=department.d_id);
-- Using EXISTS
select fullname, age,gender,location from employees_table where exists(select * from department where employees_table.d_id=department.d_id);

