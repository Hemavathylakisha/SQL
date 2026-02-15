create database shopper;
use shopper;
select * from shop_emp;
create table shop_emp(rollno int, name varchar(255), age int, city varchar(255), gender varchar(255));

/*DML COMMANDS*/
/*INSERT*/
insert into shop_emp values(1,'amit',20,'chennai','male');
insert into shop_emp values(2,'vinisha',22,'bangalore','female');
insert into shop_emp values(3,'anu',30,'delhi','female');
INSERT INTO shop_emp VALUES (4, 'Rahul', 20, 'Delhi','male');
INSERT INTO shop_emp VALUES (5, 'Anita', 22, 'Mumbai','female');
INSERT INTO shop_emp VALUES (6, 'Suresh', 21, 'Chennai','male');
INSERT INTO shop_emp VALUES (7, 'Priya', 23, 'Delhi','femlale');
INSERT INTO shop_emp VALUES (8, 'Amit', 19, 'Pune','male');

select * from shop_emp;

/*UPDATE*/
update shop_emp set age=25, city='agra'  where rollno=7;

/*DELETE - based on unique value remove any row of data*/
DELETE from shop_emp where rollno=7;
