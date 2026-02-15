create database usermanagement;
use usermanagement;
- -- commit and roll back --- 

CREATE TABLE employees ( 
id INT PRIMARY KEY, 
name VARCHAR(100), 
manager_id INT 
); 

start transaction;
INSERT INTO employees (id, name, manager_id) VALUES
(1, 'Alice', NULL),      
(2, 'Bob', 1),           
(3, 'Charlie', 1),       
(4, 'David', 2),         
(5, 'Eve', 2);  

delete from employees2 where id=2; 
savepoint s2; 
delete from employees2 where id=3; 
savepoint s3; 
delete from employees2 where id=5; 
savepoint s4; 

delete from employees2 where id=1;
ROLLBACK; 
commit;
select * from employees;

select user from mysql.user;

-- create new user -- 
create user ajith identified by '123'; 

-- permission -- 
show grants for ajith; 

CREATE TABLE employees1 ( 
id INT PRIMARY KEY, 
name VARCHAR(100), 
manager_id INT 
); 
INSERT INTO employees1 (id, name, manager_id) VALUES 
(1, 'Alice', NULL),      
(2, 'Bob', 1),           
(3, 'Charlie', 1),       
(4, 'David', 2),         
(5, 'Eve', 2);  

-- CEO, no manager -- Reports to Alice -- Reports to Alice -- Reports to Bob 

grant all privileges on employees1 to ajith; 

revoke all privileges on employees1 from ajith;

 -- current user-- 
select current_user();


 -- show current logged user -- 
select user,host,db,command from information_schema.processlist; 

-- change pass -- 
set password for ajith='456';