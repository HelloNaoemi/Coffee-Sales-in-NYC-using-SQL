-- view all data
select *
from csvcoffee;

-- total transactions
select 
	count(distinct transaction_id) AS total_transactions
from csvcoffee;

-- total quantity sold
select sum(transaction_qty) AS total_quantity
from csvcoffee;

-- total sales
select round(sum(unit_price*transaction_qty), 2) AS totalsales
from csvcoffee;

-- average transaction value (ARV) 
SELECT ROUND(SUM(unit_price*transaction_qty)/COUNT(DISTINCT transaction_id), 2) AS avg_transaction_value
FROM csvcoffee;

-- sales by month not complete
select 
	date_format(str_to_date(transaction_date, '%d-%m-%Y'), '%Y-%m') AS month,
    round(sum(unit_price*transaction_qty), 2) AS total_sales
from csvcoffee
group by month 
order by month;

-- sales by store location
select 
	store_location,
    round(sum(unit_price*transaction_qty), 2) AS total_sales
from csvcoffee
group by store_location
order by total_sales DESC;

-- sales by product category
select 
	product_category, 
    round(sum(unit_price*transaction_qty), 2) AS total_sales
from csvcoffee
group by product_category
order by total_sales DESC;


-- Top 10 Best-Selling Products
select 
	product_detail,
    round(sum(unit_price*transaction_qty), 2) AS total_sales
from csvcoffee
group by product_detail
order by total_sales DESC
LIMIT 10;

-- Sales by Hour of Day 
select 
	hour(transaction_time) AS 'hour',
    round(sum(unit_price*transaction_qty), 2) AS total_sales
from csvcoffee
group by 'hour'
order by 'hour';

-- Hours most transaction occur
select 
    hour(STR_TO_DATE(transaction_time, '%h:%i %p')) AS hour,
    round(sum(unit_price * transaction_qty), 2) AS total_sales,
    count(*) AS total_transactions
from csvcoffee
group by hour(STR_TO_DATE(transaction_time, '%h:%i %p'))
order by hour(STR_TO_DATE(transaction_time, '%h:%i %p'));



