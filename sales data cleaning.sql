select * from `sales data`;
-----------------------------------------------------
-- copy of sales data

CREATE TABLE `sales data 1` (
  `transaction_id` int DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `customer_name` text,
  `email` text,
  `purchase_date` text,
  `product_id` int DEFAULT NULL,
  `category` text,
  `price` double DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `total_amount` text,
  `payment_method` text,
  `delivery_status` text,
  `customer_address` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
insert into `sales data 1` select * from `sales data`;
select * from `sales data 1`;
--------------------------------------------------------------------------------
-- remove duplicate values

select *, row_number() over(partition by transaction_id,customer_id) as row_num from `sales data 1`;

with cte as 
(select *, row_number() over(partition by transaction_id,customer_id) as row_num from `sales data 1`)
select * from cte where row_num>1;

select * from `sales data 1` where  transaction_id in(1001,1004,1030);

CREATE TABLE `sales data 2` (
  `transaction_id` int DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `customer_name` text,
  `email` text,
  `purchase_date` text,
  `product_id` int DEFAULT NULL,
  `category` text,
  `price` double DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `total_amount` text,
  `payment_method` text,
  `delivery_status` text,
  `customer_address` text,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
insert into `sales data 2`
select *, row_number() over(partition by transaction_id,customer_id) as row_num from `sales data 1`;
select * from `sales data 2`;

select * from `sales data 2` where row_num>1;
select * from `sales data 2` where  transaction_id in(1001,1004,1030);
delete from `sales data 2` where row_num>1;
--------------------------------------------------------------------------------------------

-- checking null and blank values in each column of  sales data 2 and fixing 

-- transaction _id

select * from `sales data 2` where transaction_id is null or transaction_id='';  
---------------------------------------------------------------------------------
-- customer_id

select * from `sales data 2` where customer_id is null or customer_id='';    
---------------------------------------------------------------------------------

-- customer_name (replace null values to unavailable)

select * from `sales data 2` where customer_name is null or ccustomer_name='';
update `sales data 2` set customer_name= 'unavailable'  where customer_name is null or customer_name='';    
select `customer_name` from `sales data 2` where `customer_name` ='unavailable';
--------------------------------------------------------------------------------------------

-- email (null the invalid email)

select * from `sales data 2` where email is null or email='';
select email from `sales data 2` where email not like '%@%';     
update `sales data 2` set email=null where email not like '%@%';
---------------------------------------------------------------------------

-- purchase_date ( null invalid date '2024-02-30')
-- convert string to date formate
-- changing data type to 'date' 

select purchase_date from `sales data 2`;
select purchase_date from `sales data 2` where purchase_date= '2024-02-30';
update `sales data 2` set purchase_date = null  where purchase_date ='2024-02-30';
update `sales data 2` set purchase_date = str_to_date(purchase_date,'%d/%m/%Y');
alter table `sales data 2` modify purchase_date date;
-----------------------------------------------------------------------------------

-- product_id

select * from `sales data 2` where product_id is null or product_id='';
select product_id from `sales data 2`;
----------------------------------------------------------------------------------

-- category
-- replace null or blanck cells to 'unawailable'

select  * from `sales data 2` where category is null or category='';
select category from `sales data 2`;
select distinct category from `sales data 2`;
update `sales data 2` set category='unavailable' where category is null or category='';
----------------------------------------------------------------------------------------------

--  price
-- changing the data type double to decimal

select  * from `sales data 2` where  price is null or price ='';
alter table `sales data 2` modify price decimal;
------------------------------------------------------------------------------

-- quantity
-- remove negative(-)symbols 

select  * from `sales data 2` where  quantity is null or quantity='';
select quantity from `sales data 2`;
update `sales data 2` set quantity=abs(quantity);
-------------------------------------------------------------------------------

-- total_amount
-- find out the unfilled total amount (price*quantity)
-- changing the data type text to decimal

select  * from `sales data 2` where  total_amount is null or total_amount='';
update `sales data 2` set  total_amount= price*quantity;
update `sales data 2` set total_amount=round(total_amount,2) ;
alter table `sales data 2` modify total_amount decimal;

--------------------------------------------------------------------------------------

-- payment_method
-- replace proper word ('creditcard','CC','credit') to 'Credit Card'
-- replace null or blank cells to 'unknown'

select  * from `sales data 2` where  payment_method is null or payment_method='';
select distinct payment_method from `sales data 2`;
update `sales data 2` set payment_method='Credit Card' where payment_method in ('creditcard','CC','credit');
select distinct payment_method from `sales data 2`;
update `sales data 2` set payment_method='unknown' where payment_method is null or payment_method='';
---------------------------------------------------------------------------------------

-- delivery_status
-- replace null or blank cells to 'unknown'

select  * from `sales data 2` where  delivery_status is null or delivery_status='';
select distinct delivery_status from `sales data 2`;
update `sales data 2` set delivery_status='unknown' where delivery_status is null or delivery_status='';

---------------------------------------------------------------------------------------

-- customer_address
-- replace null or blank cells to 'unavailable'

select  * from `sales data 2` where customer_address  is null or customer_address='';
update `sales data 2` set customer_address='unavailable' where customer_address  is null or customer_address='';
--------------------------------------------------------------------------------
--  correcting invalid data types

alter table `sales data 2` 
modify column  customer_name varchar(100),
modify column email varchar(100),
modify column category varchar(100),
modify column payment_method varchar(100),
modify column delivery_status varchar(100),
modify column customer_address varchar(200);
------------------------------------------------------------
-- deleting colum row_num (checking duplication)

alter table `sales data 2` drop column row_num;
------------------------------------------------

select * from `sales data 2`