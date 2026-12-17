create database sql_practice;
use sql_practice;


create table orders (
    orderid int primary key,
    customerid varchar(20) not null,
    productname varchar(100) not null,
    category varchar(50) not null,
    country varchar(50) not null,
    orderdate date not null,
    shipdate date null,
    quantity int not null,
    unitprice decimal(10,2) not null,
    sales decimal(10,2) not null,
    discount decimal(10,2) null,
    profit decimal(10,2) not null
);

insert into orders (
    orderid,
    customerid,
    productname,
    category,
    country,
    orderdate,
    shipdate,
    quantity,
    unitprice,
    sales,
    discount,
    profit
)values
(1,'c101','office chair','furniture','usa','2023-01-15','2023-01-18',2,250.00,500.00,0.10,80.00),
(2,'c102','gaming chair','furniture','usa','2023-03-10','2023-03-12',1,700.00,700.00,0.20,120.00),
(3,'a103','laptop','technology','germany','2023-05-05','2023-05-08',3,400.00,1200.00,0.15,250.00),
(4,'b104','desk lamp','office supplies','uk','2022-11-20','2022-11-25',5,40.00,200.00,0.05,30.00),
(5,'c105','tablet','technology','usa','2023-07-01',null,1,350.00,350.00,null,-20.00),
(6,'d106','bookshelf','furniture','canada','2024-01-12','2024-01-15',4,150.00,600.00,0.25,90.00),
(7,'c107','monitor','technology','usa','2023-09-09','2023-09-14',2,275.00,550.00,0.00,60.00),
(8,'e108','printer','technology','france','2023-04-18',null,1,180.00,180.00,0.10,-15.00),
(9,'c109','wooden chair','furniture','uk','2023-12-05','2023-12-09',6,120.00,720.00,0.30,140.00),
(10,'f110','mouse','technology','germany','2023-06-22','2023-06-24',10,25.00,250.00,0.05,40.00),
(11,'c111','conference chair','furniture','usa','2022-08-14','2022-08-19',3,320.00,960.00,0.10,-50.00),
(12,'g112','phone','technology','india','2023-02-11','2023-02-15',2,500.00,1000.00,0.20,200.00),
(13,'h113','binder','office supplies','usa','2023-10-01','2023-10-03',1,15.00,15.00,0.00,5.00),
(14,'c114','standing desk','furniture','germany','2023-11-19','2023-11-22',2,650.00,1300.00,0.10,300.00),
(15,'i115','headphones','technology','usa','2024-02-05','2024-02-07',4,80.00,320.00,0.05,45.00),
(16,'c116','study chair','furniture','usa','2023-08-08',null,5,210.00,1050.00,0.40,180.00),
(17,'j117','router','technology','uk','2023-03-30','2023-04-02',2,150.00,300.00,null,-10.00),
(18,'c118','filing cabinet','furniture','canada','2023-05-21','2023-05-25',1,450.00,450.00,0.20,70.00),
(19,'k119','desk chair pro','furniture','usa','2023-06-01','2023-06-05',2,480.00,960.00,0.10,150.00),
(20,'c120','server rack','technology','germany','2023-07-17','2023-07-20',1,1100.00,1100.00,0.05,220.00);

-- section 1
-- basic Questions
-- Q1
select *
from orders;

-- Q2
select orderid, customerid, sales
from orders;

-- Q3
select sales 
from orders 
where sales >500;

 -- Q4
select quantity 
from orders
where quantity = 1;

-- Q5
select * 
from orders
where country ='usa';

-- Q6
select distinct country
from orders;
 
 -- Q7
 select profit 
 from orders
 where profit <0;
 
 -- Q8
 select * from orders
 where discount >= 0.2;
 
 -- Q9
 select * from orders 
 where shipdate is null;
 
 -- Q10
 select * from orders
 where sales = quantity * unitprice;
 
 
 
 -- section 2 
 -- Intermediate Questions
 
 
 -- Q1
 select * 
 from orders
 where country = 'usa'
 and sales >300;
 
 -- Q2
 select *
 from orders 
 where category = 'furniture'
 or category = 'technology';
 
 -- Q3
 select * from orders
 where customerid like 'C%';
 
 -- Q4
 select *
 from orders 
 where orderdate between '2023-01-01' and '2023-12-31';
 
 -- Q5
 select * 
 from orders
 where country in ('USA', 'UK', 'Germany')
order by Sales desc;
 
 -- section 3
 -- Advanced Questions
 
 
 -- Q1
 SELECT *
FROM orders
WHERE Sales > 500
AND Profit > 0
ORDER BY Profit DESC;

-- Q2
SELECT *
FROM orders
WHERE Discount IS NOT NULL
AND Discount > 0
ORDER BY Discount ASC;

-- q3
SELECT *
FROM orders
WHERE (Quantity * UnitPrice) - Discount > 1000;

-- Q4
SELECT *
FROM orders
WHERE (Quantity * UnitPrice) * (1 - COALESCE(Discount, 0)) > 1000;

-- Q5 
SELECT DISTINCT CustomerID
FROM orders
WHERE Country = 'USA'
AND Profit < 0
ORDER BY CustomerID ASC;