use shopper;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    amount DECIMAL(10,2),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Customers VALUES (1, 'Amit', 'Hyderabad');
INSERT INTO Customers VALUES (2, 'Neha', 'Delhi');
INSERT INTO Customers VALUES (3, 'Rahul', 'Mumbai');
INSERT INTO Customers VALUES (4, 'Sneha', 'Chennai');

INSERT INTO Orders VALUES (101, '2025-01-10', 5000.00, 1);
INSERT INTO Orders VALUES (102, '2025-01-11', 3000.00, 1);
INSERT INTO Orders VALUES (103, '2025-01-15', 7000.00, 2);
INSERT INTO Orders VALUES (104, '2025-01-20', 2000.00, 5);  -- ❌ ERROR (No customer 5)
INSERT INTO Orders VALUES (105, '2025-01-25', 4500.00, NULL);

select * from Customers;
select * from Orders;

-- Inner Join
-- way1
select customer_name,city,order_date,amount 
from Customers 
inner join  
Orders on Customers.customer_id=Orders.customer_id;

-- way2
select c.customer_name,c.city,o.order_date,o.amount from 
customers c
inner join 
orders o on c.customer_id=o.customer_id;

-- Left Join
select c.customer_name,c.city,o.order_date,o.amount from 
customers c
left join 
orders o on c.customer_id=o.customer_id;

-- Right join
select c.customer_name,c.city,o.order_date,o.amount from 
customers c
right join 
orders o on c.customer_id=o.customer_id;

-- Full join
 select c.customer_name,c.city,o.order_date,o.amount from 
customers c
left join orders o on c.customer_id=o.customer_id
union
select c.customer_name,c.city,o.order_date,o.amount from 
customers c
right join orders o on c.customer_id=o.customer_id;