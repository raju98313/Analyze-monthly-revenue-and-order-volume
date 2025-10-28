create database orders;
use orders;

select * from sales_data;

-- Extract Month from Sale_Date
-- Extract Month from Sale_Date
SELECT 
    EXTRACT(MONTH FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_month
FROM sales_data;

-- this give  the null values 

-- Group by Year and Month from Sale_Date
-- Group by Year and Month from Sale_Date
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_year,
    EXTRACT(MONTH FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_month
FROM sales_data
GROUP BY sale_year, sale_month
ORDER BY sale_year, sale_month;


-- Monthly Revenue using SUM()
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_year,
    EXTRACT(MONTH FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_month,
    SUM(Sales_Amount) AS total_revenue
FROM sales_data
GROUP BY sale_year, sale_month
ORDER BY sale_year, sale_month;

-- Monthly Order Volume using COUNT(DISTINCT Product_ID)
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_year,
    EXTRACT(MONTH FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_month,
    COUNT(DISTINCT Product_ID) AS order_volume
FROM sales_data
GROUP BY sale_year, sale_month
ORDER BY sale_year, sale_month;


-- Monthly Revenue and Order Volume Sorted by Year and Month
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_year,
    EXTRACT(MONTH FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_month,
    SUM(Sales_Amount) AS total_revenue,
    COUNT(DISTINCT Product_ID) AS order_volume
FROM sales_data
GROUP BY sale_year, sale_month
ORDER BY sale_year ASC, sale_month ASC;

-- Monthly Revenue and Order Volume for Jan–Jun 2023
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_year,
    EXTRACT(MONTH FROM STR_TO_DATE(Sale_Date, '%d-%m-%Y')) AS sale_month,
    SUM(Sales_Amount) AS total_revenue,
    COUNT(DISTINCT Product_ID) AS order_volume
FROM sales_data
WHERE STR_TO_DATE(Sale_Date, '%d-%m-%Y') BETWEEN '2023-01-01' AND '2023-06-30'
GROUP BY sale_year, sale_month
ORDER BY sale_year, sale_month;