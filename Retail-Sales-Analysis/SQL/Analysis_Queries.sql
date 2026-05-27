-- Data Analysis & Business Key Problems & Answers


-- Write a SQL query to retrieve all columns for sales made on '2022-11-05'

Select * From Retail_sales

Where  sale_date='2022-11-05'

/* Write a SQL query to retrieve all transactions where the category is 'Clothing' and

 the quantity sold is more than 3 in the month of Nov-2022*/

 Select * From Retail_sales
 
 Where category='Clothing' and quantiy>3 

 and sale_date >= '2022-11-01' and sale_date <='2022-11-30'

 --Write a SQL query to calculate the total sales for each category.

 Select Distinct(category),Count(*) as 'Total_orders',

 Sum(total_sale) as net_sales

 From Retail_sales 
 
 Group by category

 /*Write a SQL query to find the average age of customers who

 purchased items from the 'Beauty' category.*/

 Select Avg(Age) as Avg_age 

 From Retail_sales R Join Customers C 

 On C.customer_id=R.customer_id

 Where category='Beauty'

 --Write a SQL query to find all transactions where the total_sale is greater than 1000.

 Select * From Retail_sales

 Where total_sale>1000

 /*Write a SQL query to find the total number of transactions made by each

 gender in each category.*/

 Select category,Gender,Count(transactions_id) as total_transactions

 From Retail_sales R Join Customers C

 On R.customer_id=C.customer_id

 Group by category,Gender

 ORDER BY category

 /* Write a SQL query to calculate the average sale for each month.

 Find out best selling month in each year */

 Select Year(sale_date) as 'Year',DateName(Month,sale_date) as 'Month',
 Round(Avg(total_sale),2) as avg_sales

 From Retail_sales

 Group by Year(sale_date),Month(sale_date),DateName(Month,sale_date)

 Order by Year(sale_date),Month(sale_date)

 --Write a SQL query to find the top 5 customers based on the highest total sales

 Select Top 5 customer_id,Sum(total_sale) as total_sales

 From Retail_sales

 Group by customer_id

 Order by total_sales Desc

 /*Write a SQL query to find the number of unique customers

 who purchased items from each category. */

 Select category,Count(Distinct customer_id) as 'unique customers'
 
 From Retail_sales

 Group by category

 /* Write a SQL query to create each shift and number of orders 

 (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)*/

 SELECT 
    CASE
        WHEN DATEPART(HOUR, sale_time) < 12 THEN 'Morning'
        WHEN DATEPART(HOUR, sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(*) AS total_orders
FROM Retail_sales
GROUP BY 
    CASE
        WHEN DATEPART(HOUR, sale_time) < 12 THEN 'Morning'
        WHEN DATEPART(HOUR, sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END;

