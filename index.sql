use crio;

-- without index need full scan table to retrieval of data on db, with index ensures that fast retrieval and 
-- insert,delete,update will be slow, uses btree in structure with the types of primary,unique,composite,clustuered and on clustered
-- use cases in where, joins, order by, group by

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15)
);
INSERT INTO Customer (customer_id, customer_name, email, phone_number) VALUES
(1, 'Rahul Sharma', 'rahul.sharma@email.com', '9876543210'),
(2, 'Priya Verma', 'priya.verma@email.com', '9123456780'),
(3, 'Amit Kumar', 'amit.kumar@email.com', '9988776655'),
(4, 'Neha Singh', 'neha.singh@email.com', '9090909090'),
(5, 'Rohan Patel', 'rohan.patel@email.com', '9812345678'),
(6, 'Sneha Reddy', 'sneha.reddy@email.com', '9700012345'),
(7, 'Vikram Joshi', 'vikram.joshi@email.com', '9898989898'),
(8, 'Anjali Mehta', 'anjali.mehta@email.com', '9765432109'),
(9, 'Karan Malhotra', 'karan.malhotra@email.com', '9654321098'),
(10, 'Pooja Nair', 'pooja.nair@email.com', '9543210987');

select * from customer;

show indexes from customer;

-- create index name_index  on customer(customer_name);

select * from customer where customer_name= "Pooja Nair";

alter table customer drop index name_index;

create index name_email on customer(customer_name,email);

select * from customer where customer_name='Pooja Nair' 
and email = 'pooja.nair@email.com';