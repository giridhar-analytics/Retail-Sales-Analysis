-- SQL Retail Sales Analysis
Create Database Sales_Analysis

-- Create Table

Create Table Retail_sales(
            transactions_id int primary key,
             sale_date Date,
             sale_time Time,
             customer_id int,
             gender nvarchar(20),
             age int,
             category nvarchar(25),
             quantiy int,
             price_per_unit Float,
             cogs Float,
             total_sale Float
          )
Select Top 10 * 

From Retail_sales

Select Count(*) 

From Retail_sales

-- Data Cleaning

Select * From Retail_sales

Where transactions_id is null

     or  sale_date  is null

     or  sale_time is null

     or  customer_id is null

     or  gender is null

     or  age is null

     or  category is null

     or  quantiy is null

     or  price_per_unit  is null

     or  cogs is null

     or  total_sale is null


DELETE FROM retail_sales

WHERE 
    transaction_id IS NULL
    OR
    sale_date IS NULL
    OR
    sale_time IS NULL
    OR
    gender IS NULL
    OR
    category IS NULL
    OR
    quantity IS NULL
    OR
    cogs IS NULL
    OR
    total_sale IS NULL;

Select customer_id,Max(gender),Max(age) 

From Retail_sales

Group by customer_id

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    gender NVARCHAR(20),
    age INT
)


Insert into Customers 
SELECT customer_id, gender, age
FROM (
    SELECT customer_id,
           gender,
           age,
           ROW_NUMBER() OVER (
               PARTITION BY customer_id
               ORDER BY gender_count DESC
           ) AS rn
    FROM (
        SELECT customer_id,
               gender,
               age,
               COUNT(*) OVER (PARTITION BY customer_id, gender ) AS gender_count
        FROM Retail_sales
    ) t1
) t2
WHERE rn = 1;

ALTER TABLE Retail_sales 

DROP COLUMN Gender, age

-- Data Exploration

-- How many sales we have?

SELECT COUNT(*) as total_sale

FROM retail_sales

-- How many uniuque customers we have ?

SELECT COUNT(DISTINCT customer_id) as total_sale 

FROM retail_sales

-- How many uniuque category we have?

SELECT DISTINCT category

FROM retail_sales
