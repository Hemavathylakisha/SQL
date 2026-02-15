create database Ecommerce;
use Ecommerce;

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price INT,
    stock INT,
    city VARCHAR(30)
);

INSERT INTO products VALUES (1, 'Airpods', 'Electronics', 25000, 10, 'Delhi');
INSERT INTO products VALUES (2, 'Android Phone', 'Electronics', 30000, 15, 'Mumbai');
INSERT INTO store_products VALUES (3, 'Laptop', 'Electronics', 60000, 5, 'Bangalore');
INSERT INTO products VALUES (4, 'Chair', 'Furniture', 8000, 20, 'Delhi');
INSERT INTO products VALUES (5, 'Table', 'Furniture', 12000, 8, 'Pune');
INSERT INTO store_products VALUES (6, 'Shirt', 'Clothing', 3000, 25, 'Delhi');
INSERT INTO products VALUES (7, 'Shoes', 'Clothing', 5000, 12, 'Mumbai');
INSERT INTO products VALUES (8, 'Monitor', 'Electronics', 30000, 6, 'Delhi');

select * from store_products;

delete from products where product_id=6;
update products set product_id=5 where product_id=7;
update products set product_id=6 where product_id=8;
update products set product_id=7 where product_name='Table';
update products set product_id=8 where price=3000;

/*DDL*/
/*Add a new column brand of type VARCHAR(30) to the products table.*/
alter table products add column brand varchar(30);

/* Rename the table products to store_products*/
alter table products rename to store_products;

/*Change the column name stock to quantity*/
alter table store_products change column stock quantity float; 

/*Modify the price column to allow decimal values.*/
alter table store_products modify column price decimal;

/*Remove the column brand from the table*/
alter table store_products drop column brand;

/*Truncate the table store_products*/
truncate table store_products;

/*drop table store_products*/
drop table store_products;

/*DATA MANIPULATION (DML)*/
/*Insert two new product records in a single query*/
insert into store_products(product_id,product_name,category,price,quantity,city) values
(9,'dinning','furniture',30000,1,'kerala'),
(10,'Handbag','cosmetics',20000,3,'agra');

/*Increase the price by 5000 for products that belong to Delhi city*/
update store_products set price=price+5000 where city='delhi';

/*Reduce the price by 10% for products in the Furniture category*/
update store_products set price=price-(price*0.10) where category='furniture';

/*Change the city to ‘Pune’ for products whose price is less than 15000*/
update store_products set city='agra' where price<=15000;

/*Delete products that belong to the Clothing category and are from Delhi*/
delete from store_products where category='clothing' and city='delhi';

/*Delete products whose stock is less than 10*/
delete from store_products where quantity<10;

/*SELECT + WHERE + LIKE*/
/*Display products that are not from Delhi and whose price is greater than 20000*/
select * from store_products where price<20000 and city not like 'delhi';

/*Display products whose name starts with ‘A’ or ends with ‘r’*/
select * from store_products where product_name like 'L%' or '%p';

/*Display products whose category contains letter ‘a’ but does not contain letter ‘o’*/
select * from store_products where product_name like '%a%' and product_name not like '%o%';

/*Display products whose city name starts with ‘D’ and ends with ‘i’*/
select * from store_products where city like '%D%' and city like '%i';

/*Display products whose name has exactly 5 characters*/
select * from store_products where length(product_name)=5;

/*DISTINCT / ORDER BY / LIMIT*/
/*Display distinct cities in ascending order.*/
select distinct city 'desc' from store_products;

/*Display all products sorted by category in ascending order and price in descending order.*/
select * from store_products order by category ASC, price DESC;

/*23. Display the second highest priced product.*/
SELECT * FROM store_products WHERE price = (
    SELECT MAX(price) FROM store_products
    WHERE price < (
        SELECT MAX(price) FROM store_products
    )
); 

/*24. Display the third lowest priced product.*/
SELECT * FROM store_products WHERE price = (
    SELECT MIN(price) FROM store_products WHERE price > (
        SELECT MIN(price) FROM store_products WHERE price > (
            SELECT MIN(price) FROM store_products
        )
    )
);

/*25. Display the top 3 products sorted by stock in descending order, and if stock is the same, sort by price in ascending order.*/
SELECT * FROM store_products ORDER BY quantity DESC, price ASC LIMIT 3;