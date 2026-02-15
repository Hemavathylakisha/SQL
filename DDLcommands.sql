show databases;
create database employee;
use employee;
create table emp_data(rollno int, name varchar(255), age int, city varchar(255), gender varchar(255));

insert into emp_details values(1,'amit',20,null,'chennai','male');
insert into emp_details values(2,'vinisha',22,null,'bangalore','female');
insert into emp_details values(3,'anu',30,null,'delhi','female');
INSERT INTO emp_details VALUES (4, 'Rahul', 20,null, 'Delhi','male');
INSERT INTO emp_details VALUES (5, 'Anita', 22,null, 'Mumbai','female');
INSERT INTO emp_details VALUES (6, 'Suresh', 21,null, 'Chennai','male');
INSERT INTO emp_details VALUES (7, 'Priya', 23,null, 'Delhi','femlale');
INSERT INTO emp_details VALUES (8, 'Amit', 19,null, 'Pune','male');

INSERT into emp_details(rollno,name,age,join_date,city,feministics) values
(11,'rana',30,null,'chennai','male'),
(21,'anusha',22,null,'bangalore','female'),
(31,'abi',40,null,'delhi','female');

select * from emp_details;

/*ALTER TABLE*/
/*ADD COLUMN*/
alter table emp_data add column joining_date date;
alter table emp_data add column join_date date after age;

/*DROP COLUMN*/
alter table emp_data drop column joining_date;

/*CHANGE COLUMN - existin column can change with that type of data*/
alter table emp_data change column gender feministics varchar(255);

/*MODIFY COLUMN* - can change only data type / constraints */
alter table emp_data modify column city varchar(200) ;

/*RENAME TABLE*/
alter table emp_data rename to emp_details; 

/*TRUNCATE - delete table data only,keeps on structure*/
TRUNCATE table emp_details;