create database main;
use main;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    amount DECIMAL(10,2)
);

-- INSERT 20 RECORDS

INSERT INTO Customers VALUES
(1,'John','New York'),
(2,'Emma','London'),
(3,'David','Paris'),
(4,'Sophia','Berlin'),
(5,'Michael','Rome'),
(6,'Olivia','Madrid'),
(7,'Daniel','Tokyo'),
(8,'Isabella','Dubai');

INSERT INTO Orders VALUES
(101,1,'Laptop',800),
(102,1,'Mouse',50),
(103,2,'Mobile',600),
(104,3,'Keyboard',100),
(105,3,'Monitor',300),
(106,4,'Tablet',400),
(107,5,'Laptop',900),
(108,5,'Mouse',40),
(109,6,'Mobile',700),
(110,7,'Laptop',850),
(111,7,'Tablet',450),
(112,2,'Headphone',150);

select * from Customers;
select * from Orders;

-- 20 PRACTICE TASKS 

-- 1 . Display all customers and their orders (INNER JOIN)
	select c.customer_name,c.city,o.product,o.amount from Customers c 
    inner join 
    Orders o on c.customer_id=o.customer_id;
    
-- 2 . Display all customers even if they have no orders (LEFT JOIN)
select c.customer_name,c.city,o.product,o.amount from Customers c
left join Orders o on c.customer_id=o.customer_id;

-- 3 . Display all orders with customer names (RIGHT JOIN)
select c.customer_name,o.order_id from Customers c
right join 
Orders o on c.customer_id=o.customer_id;

-- 4 . Show customer name and total order amount (GROUP BY)
select c.customer_name,sum(o.amount) as totalorderamount from Customers c
 inner join orders o on c.customer_id=o.customer_id
 group by customer_name;

-- 5 . Show customers whose total purchase > 1000 (GROUP BY + HAVING)
select c.customer_name,sum(o.amount) as totalpurchase from Customers c 
inner join orders o on c.customer_id=o.customer_id
group by customer_name having totalpurchase > 1000;

-- 6 . Count number of orders per customer
select c.customer_name,count(o.order_id) as nooforders from Customers c 
inner join orders o on c.customer_id=o.customer_id
group by customer_name;

-- 7 . Show customers who placed more than 1 order (HAVING)
select c.customer_name,count(o.order_id) as nooforders from Customers c 
inner join orders o on c.customer_id=o.customer_id
group by customer_name having nooforders > 1;

-- 8 . Display city-wise total sales
select c.city,sum(o.amount) as totalsales from Customers c 
right join orders o on c.customer_id=o.customer_id
group by city;
 
-- 9 . Show cities where total sales > 1000 (HAVING)
select c.city,sum(o.amount) as totalsales from Customers c 
right join orders o on c.customer_id=o.customer_id
group by city having totalsales > 1000;

-- 10 . Find highest total purchasing customer (GROUP BY + ORDER BY)
SELECT c.customer_name, SUM(o.amount) AS total_purchase
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_purchase DESC
LIMIT 1;

-- 11 . Show product-wise total sales
SELECT product, SUM(amount) AS total_sales
FROM Orders
GROUP BY product;

-- 12 . Show products sold more than once (HAVING COUNT > 1)
SELECT product, COUNT(*) AS total_orders
FROM Orders
GROUP BY product
HAVING total_orders > 1;

-- 13 . Show average order amount per customer
SELECT c.customer_name, AVG(o.amount) AS avg_order_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

-- 14 . Show customers whose average order amount > 500 (HAVING)
SELECT c.customer_name, AVG(o.amount) AS avg_order_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name having avg_order_amount>500;

-- 15 . Count total customers in each city
SELECT city, COUNT(*) AS total_customers
FROM Customers
GROUP BY city;

-- 16 . Show city-wise number of orders
SELECT c.city, COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.city;

-- 17 . Show customers who bought Laptop (using JOIN only)
SELECT DISTINCT c.customer_name
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.product = 'Laptop';

-- 18 . Show total sales for each product by city
SELECT c.city, o.product, SUM(o.amount) AS total_sales
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.city, o.product;

-- 19 . Show customers who made purchases between 500 and 1000
SELECT DISTINCT c.customer_name
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.amount BETWEEN 500 AND 1000;

-- 20 . Show cities having more than 2 orders
SELECT c.city, COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING COUNT(o.order_id) > 2;
