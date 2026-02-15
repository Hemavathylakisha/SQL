use ecommerce;
/*Create Table*/
CREATE TABLE orders (
    order_id INT,
    customer_name VARCHAR(50),
    product_category VARCHAR(50),
    product_name VARCHAR(50),
    quantity INT,
    price INT,
    order_date DATE,
    city VARCHAR(50)
);

/*Inser*
INSERT INTO orders VALUES(
(1, 'Amit', 'Electronics', 'Mobile', 2, 15000, '2024-01-10', 'Delhi'),
(2, 'Ravi', 'Electronics', 'Laptop', 1, 55000, '2024-01-12', 'Mumbai'),
(3, 'Neha', 'Furniture', 'Chair', 4, 3000, '2024-01-15', 'Pune'),
(4, 'Priya', 'Furniture', 'Table', 1, 12000, '2024-01-18', 'Delhi'),
(5, 'Karan', 'Clothing', 'Jeans', 3, 2000, '2024-01-20', 'Mumbai'),
(6, 'Sneha', 'Clothing', 'Jacket', 2, 4000, '2024-01-22', 'Delhi'),
(7, 'Arjun', 'Electronics', 'Headphones', 5, 1500, '2024-01-25', 'Pune'),
(8, 'Meena', 'Clothing', 'T-Shirt', 6, 800, '2024-01-26', 'Mumbai'),
(9, 'Suresh', 'Furniture', 'Sofa', 1, 45000, '2024-01-27', 'Delhi'),
(10, 'Anita', 'Electronics', 'Tablet', 2, 22000, '2024-01-28', 'Mumbai'),
(11, 'Rahul', 'Clothing', 'Shirt', 4, 1500, '2024-01-29', 'Delhi'),
(12, 'Pooja', 'Furniture', 'Bed', 1, 50000, '2024-01-30', 'Pune'),
(13, 'Vikas', 'Electronics', 'Camera', 1, 40000, '2024-02-01', 'Mumbai'),
(14, 'Nikhil', 'Clothing', 'Shoes', 2, 3500, '2024-02-02', 'Pune'),
(15, 'Kavita', 'Furniture', 'Cupboard', 1, 30000, '2024-02-03', 'Delhi'));*/

INSERT INTO orders VALUES(1, 'Amit', 'Electronics', 'Mobile', 2, 15000, '2024-01-10', 'Delhi');
INSERT INTO orders VALUES(2, 'Ravi', 'Electronics', 'Laptop', 1, 55000, '2024-01-12', 'Mumbai');
INSERT INTO orders VALUES(3, 'Neha', 'Furniture', 'Chair', 4, 3000, '2024-01-15', 'Pune');
INSERT INTO orders VALUES(4, 'Priya', 'Furniture', 'Table', 1, 12000, '2024-01-18', 'Delhi');
INSERT INTO orders VALUES(5, 'Karan', 'Clothing', 'Jeans', 3, 2000, '2024-01-20', 'Mumbai');
INSERT INTO orders VALUES(6, 'Sneha', 'Clothing', 'Jacket', 2, 4000, '2024-01-22', 'Delhi');
INSERT INTO orders VALUES(7, 'Arjun', 'Electronics', 'Headphones', 5, 1500, '2024-01-25', 'Pune');
INSERT INTO orders VALUES(8, 'Meena', 'Clothing', 'T-Shirt', 6, 800, '2024-01-26', 'Mumbai');
INSERT INTO orders VALUES(9, 'Suresh', 'Furniture', 'Sofa', 1, 45000, '2024-01-27', 'Delhi');
INSERT INTO orders VALUES(10, 'Anita', 'Electronics', 'Tablet', 2, 22000, '2024-01-28', 'Mumbai');
INSERT INTO orders VALUES(11, 'Rahul', 'Clothing', 'Shirt', 4, 1500, '2024-01-29', 'Delhi');
INSERT INTO orders VALUES(12, 'Pooja', 'Furniture', 'Bed', 1, 50000, '2024-01-30', 'Pune');
INSERT INTO orders VALUES(13, 'Vikas', 'Electronics', 'Camera', 1, 40000, '2024-02-01', 'Mumbai');
INSERT INTO orders VALUES(14, 'Nikhil', 'Clothing', 'Shoes', 2, 3500, '2024-02-02', 'Pune');
INSERT INTO orders VALUES(15, 'Kavita', 'Furniture', 'Cupboard', 1, 30000, '2024-02-03', 'Delhi');
INSERT INTO orders VALUES(16, 'Kavita', 'Furniture', 'tables', 2, 40000, '2024-02-03', 'Delhi');

select * from orders;
/*(GROUP BY + HAVING + Aggregates ONLY)*/
-- 1️.Find total quantity sold for each product category
select product_category,count(quantity) from orders group by product_category;

-- 2️.Find average price of products in each category
select product_category,avg(price) from orders group by product_category;

-- 3️.Find maximum price in each product category
select product_category,max(price) from orders group by product_category;

-- 4️.Find total sales amount (quantity * price) for each city
select city,sum(quantity*price) as totalsales from orders group by city;

-- 5️.Find cities where total sales exceed 1,00,000
select city,sum(quantity*price) as totalsales from orders group by city having totalsales> 100000;

-- 6️.Count number of orders per product category
select product_category,count(order_id) AS total_orders from orders group by product_category;

-- 7️.Find categories having more than 4 orders
select product_category,count(order_id) as totalorders from orders group by product_category having totalorders > 4;

-- 8️.Find minimum price of products in each category
select product_category,min(price) as minpriceproducts from orders group by product_category;

-- 9️.Find customers who placed more than 1 order
select customer_name,count(order_id) as totalorders from orders group by customer_name having totalorders > 1;

-- (GROUP BY customer_name)
-- 10.Find average quantity ordered per category
select product_category,avg(quantity) from orders group by product_category;

-- 11.Find categories where average price is greater than 10,000
select product_category,avg(price) as avgprices from orders group by product_category having avgprices > 10000;
 
-- 1️2.Find cities where maximum product price is above 40,000
select city,max(price) as maxprices from orders group by city having maxprices > 40000;

-- 1️3.Find total quantity sold per product name
select product_name,sum(quantity) as totalquantitysold from orders group by product_name;

-- 1️4.Find product categories where minimum price is less than 2,000
select product_category,min(price) as minprices from orders group by product_category having minprices < 2000;

-- 1️5.Find cities having more than 3 orders
select city,count(order_id) as totalorders from orders group by city having totalorders > 3;

-- 1️6.Find total revenue per product category
select product_category,sum(quantity*price) as totalrevenue from orders group by product_category;

-- 1️7.Find categories where total quantity sold is greater than 5
select product_category,sum(quantity) as totalquantitysold from orders group by product_category having totalquantitysold > 5;

-- 1️8.Find average sales amount per city
select city,avg(quantity*price) as avgsales from orders group by city;

-- 1️9.Find customers whose total purchase amount exceeds 50,000
select customer_name,sum(quantity*price) as totalpurchaseamt from orders group by customer_name having totalpurchaseamt > 50000;

-- 2️0.Find product categories having total revenue between 50,000 and 2,00,000
select product_category,sum(quantity*price) as totalrevenue from orders group by product_category having totalrevenue between 50000 and 200000;
