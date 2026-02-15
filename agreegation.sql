create database crio;
use crio;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    age INT
);

INSERT INTO employees VALUES (1, 'Amit', 'IT', 60000, 28);
INSERT INTO employees VALUES (2, 'Ravi', 'IT', 55000, 32);
INSERT INTO employees VALUES (3, 'Priya', 'HR', 40000, 26);
INSERT INTO employees VALUES (4, 'Neha', 'HR', 42000, 30);
INSERT INTO employees VALUES (5, 'Arjun', 'Finance', 70000, 35);
INSERT INTO employees VALUES (6, 'Kiran', 'Finance', 72000, 40);
INSERT INTO employees VALUES (7, 'Suman', 'IT', 50000, 29);
INSERT INTO employees VALUES (8, 'Rahul', 'Sales', 45000, 31);
INSERT INTO employees VALUES (9, 'Anita', 'Sales', 48000, 27);
INSERT INTO employees VALUES (10, 'Vijay', 'IT', 65000, 45);

/*agreegate functions max,min,count,avg,sum*/
select * from employees;

/*count*/
select count(*) from employees;

/*avg*/
select avg(salary) from employees;

/*max*/
select max(salary) from employees;

/*min*/
select min(salary) from employees;

/*group by*/
select department,count(department) from 
employees group by department;

-- 1. Count total employees
select count(*) as totalemployees from employees;

-- 2. Total salary of all employees
select sum(salary) from employees;

-- 3. Average salary
select avg(salary) as avg_salary from employees;

-- 5.Number of employees in each department
select count(*) from employees group by department;

-- 6. Average salary per department
select department,avg(salary) from employees group by department;

-- 7. Total salary per department
select department,sum(salary) from employees group by department;

-- Aggregate with HAVING
select department ,count(emp_id) from employees 
group by department having count(emp_id) > 2;

-- 8. Departments with average salary > 50,000

select department,avg(salary) from employees
group by department having avg(salary)>50000;
