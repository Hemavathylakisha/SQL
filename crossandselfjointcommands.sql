use main;
CREATE TABLE TShirt (
    id INT PRIMARY KEY,
    tshirt_name VARCHAR(50)
);

CREATE TABLE Color (
    id INT PRIMARY KEY,
    color_name VARCHAR(50)
);

INSERT INTO TShirt VALUES (1, 'Polo');
INSERT INTO TShirt VALUES (2, 'Round Neck');
INSERT INTO TShirt VALUES (3, 'V-Neck');

INSERT INTO Color VALUES (1, 'Red');
INSERT INTO Color VALUES (2, 'Blue');

select * from Tshirt;
select * from color;

-- cross join - cartesian product every row of table 1 * every row of table 2
select t.tshirt_name,c.color_name from Tshirt t cross join color c;

-- self join - every row on the table join with the table itself, it can be usefun on comparing every row within the table, finding relationship between rows
 CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT
);
INSERT INTO Employee VALUES (1, 'John', NULL);
INSERT INTO Employee VALUES (2, 'Smith', 1);
INSERT INTO Employee VALUES (3, 'David', 1);
INSERT INTO Employee VALUES (4, 'Emma', 2);

select * from employee;

-- self join - plays within the table rows - providing not uniq table issues
select * from employee inner join employee on employee.manager_id=employee.emp_id;

select * from employee a inner join employee b on a.manager_id=b.emp_id;

select a.emp_name,b.emp_name as managername from employee a 
left join employee b on a.manager_id=b.emp_id;