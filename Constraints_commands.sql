create database shopemployee;
use shopemployee;

/*NOT NULL*/
create table emp_details(
emp_id int not null,
emp_name varchar(255)
);

/*insert with valid*/
insert into emp_details values(101,'Abi');

/*insert with not valid*/
insert into emp_details values(null,'liki');

select * from emp_details;

/*UNIQUE*/
create table Customers(
cust_id int not null,
cust_name varchar(255) unique
);

/*insert with valid*/
insert into customers values(101,'Abi');
insert into customers values(102,'seyon');
insert into customers values(103,'liki');

/*insert with not valid on id*/
insert into customers values(null,'liki');

/*insert with not valid on name*/
insert into customers values(102,'liki');

select * from customers;

/*Primary key*/
create table dealers(
	dealer_id int PRIMARY KEY, /*NOT NULL + UNIQUE*/
    dealer_name varchar(255)
    );
    
/*insert with valid id and name*/
insert into dealers values(101,'AMS dealers');

/*insert with not valid null id*/
insert into dealers values(null,'zoha producers');

/*insert with non unique name - not valid */
insert into dealers values(102,'zoha starters');
insert into dealers values(103,'zoha starters');
insert into dealers values(102,'zoha starters');

select * from dealers;

/*Forien key - link one table to another */ 
/*parent table*/
create table departments(
dept_id int PRIMARY KEY,
stock int
);
insert into departments values(1,100);
insert into departments values(2,400);

select * from departments;

/*child table*/
create table grocery(
product_id int,
dept_id int,
foreign key (dept_id) references departments(dept_id)
);

/*valid id reference from primary key into forienkey - departments to grocery*/
insert into grocery values(11,1);

/*not valid reference*/
insert into grocery values(12,3);

/*CHECK - based on condition check*/
create table voters(
voter_id int,
age int check(age>=18)
);

/*insert with valid and non valid*/
insert into voters values(10001,12);
insert into voters values(10000,20);

/*DEFAULT */
CREATE TABLE orders (
    order_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

/*Insert default auto time stamp*/
insert into orders (order_id)values(1);
select * from orders;

/*custom time stap*/
insert into orders values(2,'2024-01-01 09:00:00');

/*Auto increment*/
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(50)
);
select * from products;
/*insert productnames only id will be auto increment*/
insert into products (product_name)values("books");
insert into products (product_name)values("cosmetics");