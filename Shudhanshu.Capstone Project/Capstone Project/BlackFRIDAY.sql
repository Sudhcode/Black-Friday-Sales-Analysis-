CREATE DATABASE black_friday_data;
USE black_friday_data;
create table black_friday_data (
User_ID Int,
Product_ID varchar(20),
Gender Char(1),
Age Varchar(10),
Occupation Int,
City_Category Char(1),
Stay_In_Current_City_Years Varchar(5),
Marital_Status Int,
Product_Category_1 varchar(20),
Product_Category_2 varchar(20),
Product_Category_3 varchar(20),
Purchase int
);

Create table customer_info (
User_ID Int Primary Key,
Gender Char (1),
Age Varchar(10),
Occupation Int,
City_Category Char(1),
Stay_In_Current_City_Years Varchar(5),
Marital_Status int
);

Create table product_info (
Product_ID varchar(20) Primary Key,
Product_Category_1 varchar(20),
Product_Category_2 varchar(20),
Product_Category_3 varchar(20)
);

Create table transaction_data (
Transaction_ID Int Auto_Increment primary Key ,
User_ID Int Not Null,
Product_ID varchar (20) Not Null,
Purchase Int Not Null,

Foreign Key (User_ID) References customer_info(User_ID),
Foreign Key (Product_ID) References product_info(Product_ID),

Check(Purchase> 0)
);

Show Tables;
Select * from customer_info;
Select * from product_info;
Select * from transaction_data;


SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Black Friday Data.csv'
INTO TABLE black_friday_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

Select Count(*) as total_rows from black_friday_data;

--  Importing data from black_friday_data table to customer_info into table
Insert into customer_info
select distinct
User_ID,
Gender,
Age,
Occupation,
City_Category,
Stay_In_Current_City_Years,
Marital_Status
from black_friday_data;

Select Count(distinct User_ID) from customer_info;

-- Importing data from black_friday_data table to product_info into table

Insert into product_info
select distinct
Product_ID,
Product_Category_1,
Product_Category_2,
Product_Category_3
from black_friday_data;

Select Count(distinct Product_ID) from product_info;

-- Importing data from black_friday_data table to transaction_data into table

Insert into transaction_data (User_ID, Product_ID, Purchase)
select
User_ID,
Product_ID,
Purchase
from black_friday_data;

-- Spot-check random rows for correctness:
-- 1. Check Random Rows from Staging Table (after CSV import)

Select * from black_friday_data
order by rand()
limit 10;

-- 2. Check Random Rows from Transaction table
Select * from transaction_data
order by rand()
limit 10;

-- 3. Check Random Rows from Customer table

Select * from customer_info
order by rand()
limit 10;

-- 4. Check Random Rows from Product Table
Select * from product_info
order by rand()
limit 10;

-- 5. Verify Foreign Key Linking
Select t.User_ID, c.Gender
from transaction_data t
Join customer_info c
on t.User_ID = c.User_ID
Limit 10;

-- 6. Check for Null values
-- Missing purchase check
select * from transaction_data
where purchase is null
limit 10;

-- Negative purchase check 
select * from transaction_data
where purchase <= 0;

-- Running sanity queries:
Select count(*) from transaction_data;

Select count(distinct User_ID) from customer_info;
Select count(distinct Product_ID) from product_info;
