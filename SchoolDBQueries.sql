create database School;
show databases;
USE School;
select database();
CREATE TABLE Students(student_id int,name varchar(100),age int,course varchar(100),city varchar(50));
insert into Students values(1,'Rahul',20,'BCA','Delhi');
select * from Students;
INSERT INTO students VALUES (1, 'Rahul', 20, 'BCA', 'Delhi');
INSERT INTO students VALUES (2, 'Anita', 22, 'BSc', 'Mumbai');
INSERT INTO students VALUES (3, 'Suresh', 21, 'BCA', 'Chennai');
INSERT INTO students VALUES (4, 'Priya', 23, 'BCom', 'Delhi');
INSERT INTO students VALUES (5, 'Amit', 19, 'BA', 'Pune');
SELECT * from Students;
INSERT INTO students VALUES (2, 'Anita', 22, 'BSc', 'Mumbai');
INSERT INTO students VALUES (3, 'Suresh', 21, 'BCA', 'Chennai');
INSERT INTO students VALUES (4, 'Priya', 23, 'BCom', 'Delhi');

SELECT * FROM Students;
/*Query 1*/
SELECT * FROM Students WHERE city="Delhi";

/*Query2*/  
SELECT * FROM students WHERE age > 21;

/*Query3*/
SELECT * FROM students WHERE course = 'BCA';

/*Query4*/
SELECT * FROM students WHERE age BETWEEN 20 AND 22;

/*Query5*/
SELECT * FROM students WHERE city != 'Mumbai';

/*Query6*/
SELECT * FROM students WHERE name LIKE 'A%';

/*Query7*/
SELECT * FROM students WHERE name LIKE '%a';

/*Query8*/
SELECT * FROM students WHERE LOWER(name) LIKE '%r%';

/*Query9*/
SELECT * FROM students WHERE city LIKE 'C%';

/*Query10*/
SELECT * FROM students WHERE course LIKE '%C%';

/*Query11*/
SELECT * FROM students WHERE name LIKE 'R____';

/*Query12*/
SELECT *
FROM students WHERE age = 23 AND city = 'Delhi';

/*Query13*/
SELECT *
FROM students WHERE course = 'BCA' OR course = 'BSc';

/*Query14*/
SELECT * FROM students WHERE city NOT LIKE '%i%';

/*Query15*/
SELECT * FROM students WHERE name LIKE '_r%';

/*Query16*/
SELECT * FROM students WHERE age <= 21;

/*Query17*/
SELECT * FROM students WHERE city='pune';

/*Query18*/
SELECT * FROM students WHERE course NOT LIKE '%BA%';

/*Query19*/
SELECT * FROM students WHERE age BETWEEN 20 AND 23;

/*Query20*/
SELECT * FROM students WHERE name LIKE '%t';