use main;
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Employeedata (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    dept_id INT
);
INSERT INTO Department VALUES
(1, 'HR'),
(2, 'Sales'),
(3, 'IT'),
(4, 'Finance'),
(5, 'Marketing');

INSERT INTO Employeedata VALUES
(101, 'John', 30000, 1),
(102, 'Smith', 40000, 2),
(103, 'David', 50000, 2),
(104, 'Sara', 35000, 3),
(105, 'Ravi', 60000, 3),
(106, 'Priya', 45000, 4),
(107, 'Anil', 70000, 3),
(108, 'Neha', 20000, 1),
(109, 'Kiran', 25000, 4),
(110, 'Meena', 38000, 2);

select * from department;
select * from Employeedata;

-- practice subqueries
-- 1 . Find employees who earn more than the average salary.
select emp_name,salary from employeedata 
where salary > (
 SELECT AVG(salary) FROM Employeedata
);

-- 2 . Find employees who earn less than the average salary.
SELECT emp_name, salary
FROM Employeedata
WHERE salary < (
    SELECT AVG(salary) FROM Employeedata
);

-- 3 . Find employees who earn the maximum salary.
SELECT emp_name, salary
FROM Employeedata
WHERE salary = (
    SELECT MAX(salary) FROM Employeedata
);

-- 4 . Find employees who earn the minimum salary.
SELECT emp_name, salary
FROM Employeedata
WHERE salary = (
    SELECT MIN(salary) FROM Employeedata
);

-- 5 . Find employees who work in the 'Sales' department.
SELECT emp_name
FROM Employeedata
WHERE dept_id = (
    SELECT dept_id
    FROM Department
    WHERE dept_name = 'Sales'
);

-- 6 . Find employees who earn more than the average salary of their department.
SELECT e1.emp_name, e1.salary, e1.dept_id
FROM Employeedata e1
WHERE salary > (
    SELECT AVG(e2.salary)
    FROM Employeedata e2
    WHERE e1.dept_id = e2.dept_id
);

-- 7 . Find departments that have more than 2 employees.
SELECT dept_id
FROM Employeedata
GROUP BY dept_id
HAVING COUNT(*) > 2;

-- or
SELECT d.dept_name
FROM Department d
WHERE dept_id IN (
    SELECT dept_id
    FROM Employeedata
    GROUP BY dept_id
    HAVING COUNT(*) > 2
);

-- 8 . Find employees who belong to departments having more than 2 employees.
SELECT emp_name
FROM Employeedata
WHERE dept_id IN (
    SELECT dept_id
    FROM Employeedata
    GROUP BY dept_id
    HAVING COUNT(*) > 2
);

-- 9 . Find the department name where the highest paid employee works.
SELECT dept_name
FROM Department
WHERE dept_id = (
    SELECT dept_id
    FROM Employeedata
    WHERE salary = (
        SELECT MAX(salary) FROM Employeedata
    )
);

-- 10 . Find departments where total salary is greater than 100000.
SELECT d.dept_name
FROM Department d
WHERE dept_id IN (
    SELECT dept_id
    FROM Employeedata
    GROUP BY dept_id
    HAVING SUM(salary) > 100000
);

-- 11 . Find employees working in the department with the highest average salary.
SELECT emp_name
FROM Employeedata
WHERE dept_id = (
    SELECT dept_id
    FROM Employeedata
    GROUP BY dept_id
    ORDER BY AVG(salary) DESC
    LIMIT 1
);

-- 12 . Find employees who earn the second highest salary.
SELECT emp_name, salary
FROM Employeedata
WHERE salary = (
    SELECT MAX(salary)
    FROM Employeedata
    WHERE salary < (
        SELECT MAX(salary)
        FROM Employeedata
    )
);

-- 13 . Find departments that do not have any employees.
SELECT dept_name
FROM Department
WHERE dept_id NOT IN (
    SELECT DISTINCT dept_id
    FROM Employeedata
);

-- 14 . Find employees who earn more than all employees in the HR department.
SELECT emp_name, salary
FROM Employeedata
WHERE salary > ALL (
    SELECT salary
    FROM Employeedata
    WHERE dept_id = (
        SELECT dept_id
        FROM Department
        WHERE dept_name = 'HR'
    )
);

-- 15 . Find employees who earn more than the average of department-wise average salaries.
SELECT emp_name, salary
FROM Employeedata
WHERE salary > (
    SELECT AVG(dept_avg)
    FROM (
        SELECT AVG(salary) AS dept_avg
        FROM Employeedata
        GROUP BY dept_id
    ) AS t
);
