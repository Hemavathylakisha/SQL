create database StoredProcedure;

-- write once, stored inside the db, can be used anywhere at anytime
-- types - in,out,inout
-- reusability, better performance,security,business logic inside database

use StoredProcedure;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);
INSERT INTO employees VALUES
(1, 'Arun',   'HR',       40000),
(2, 'Bala',   'HR',       45000),
(3, 'Charan', 'IT',       60000),
(4, 'Divya',  'IT',       75000),
(5, 'Esha',   'Finance',  80000),
(6, 'Farhan', 'Finance',  55000),
(7, 'Gokul',  'Sales',    50000),
(8, 'Hari',   'Sales',    52000),
(9, 'Isha',   'IT',       90000),
(10,'Jagan',  'Marketing',47000);

select * from employees;

delimiter //
create procedure getEmployeeinfo() 
begin
select * from employees;
select emp_id from employees;
end //
delimiter ;

call getEmployeeinfo;

-- input
delimiter //
create procedure id_based_employee_details(in id int)
begin
	select * from employees where emp_id=id;
end //
delimiter ;

call id_based_employee_details(10);

-- output
delimiter //
create procedure employee_count(out result int)
begin
	select count(*) into result from employees;
end //
delimiter ;
call employee_count(@result);
select @result;

select * from employees;

-- inout
delimiter //
create procedure get_dep(inout result varchar(255))
begin
	select department into result from employees where name=result;
end //
delimiter ;
set @n='arun';
call get_dep(@n);
select @n;

alter table employees modify column salary int ;
desc employees;

delimiter //
create procedure get_sal_name(inout r1 varchar(255),inout r2 int)
begin
	select department into r1 from employees where name=r1;
    select salary into r2 from employees where emp_id=r2;
end //
delimiter ;

set @a='Isha';
set @b=9;
call get_sal_name(@a,@b);
select @a;
select @b;

select * from employees;
desc employees;

-- control statements can use
DELIMITER //

CREATE PROCEDURE CheckSalary(IN empId INT)
BEGIN
    DECLARE sal INT;

    SELECT salary INTO sal
    FROM Employees
    WHERE emp_id = empId;

    IF sal > 50000 THEN
        SELECT 'High Salary';
    ELSE
        SELECT 'Normal Salary';
    END IF;
END //

DELIMITER ;

call CheckSalary(1);