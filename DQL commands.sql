use shopper;

/*SELECT*/
select * from shop_emp;

/*WHERE*/
select * from shop_emp where city='delhi';

/*DISTINCT*/
select distinct name from shop_emp;

/*ORDERBY*/
select city from shop_emp order by rollno;

/*LIMIT*/
select name from shop_emp  limit 6;