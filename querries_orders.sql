drop table df_orders
create table df_orders (
	order_id INT Primary Key,
	order_date Date,
	ship_mode VARCHAR(20),
	segment Varchar(20),
	country varchar(20),
	city varchar(20),
	state varchar(20),
	postal_code varchar(20),
	region varchar(20),
	category varchar(20),
	sub_category varchar(20),
	product_id varchar(20),
	quantity INT,
	discount Decimal (7,2),
	sale_price Decimal (7,2),
	profit Decimal (7,2)
	)
select * from df_orders

-- 1.	Find top 10 revenue generating products

select top 10 product_id,sum(sale_price) as Revenue from df_orders
group by product_id
order by Revenue desc

-- 2.	Find top 5 highest selling products in each region

select *
from (
select region,product_id,sum(sale_price) as Revenue,
RANK () OVER(partition by region order by sum(sale_price) desc) as Rank_
from df_orders
group by region,product_id
) A
where Rank_<=5

-- 3.	Find the month over month growth comparison for year 2022 and 2023

WITH CTE as (
SELECT year(order_date) as Year_,datename(month,order_date) as Month_, sum(sale_price) as Sales From df_orders
group by year(order_date),datename(month,order_date)
) 
Select 
Month_,
SUM(case When year_ =2022 then Sales else 0 end) as Sales_2022,
SUM(case When year_ =2023 then Sales else 0 end) as Sales_2023
from CTE
Group by Month_
Order by Month_

-- 4.	For Each Category which month has the highest sale
select category,month_,year_,Sales from
(select category,datename(month,order_date) as Month_,year(order_date) as Year_,SUM(sale_price) AS Sales,
RANK () OVER(partition by category order by sum(sale_price) desc) as Rank_
from df_orders
Group by category,datename(month,order_date),year(order_date)
) A
where Rank_=1

-- 5.	which sub category has highest growth by profit in 2023 comparison to 2022
--	IN TERMS OF AMOUNT 

WITH CTE as (
SELECT sub_category,year(order_date) as Year_,sum(sale_price) as Sales From df_orders
group by sub_category,year(order_date)
) 
, CTE1 as(
Select 
sub_category,
SUM(case When year_ =2022 then Sales else 0 end) as Sales_2022,
SUM(case When year_ =2023 then Sales else 0 end) as Sales_2023
from CTE
Group by sub_category
)
select top 1 *, Sales_2023-Sales_2022 as Growth
from CTE1

--	IN TERMS OF %age

WITH CTE as (
SELECT sub_category,year(order_date) as Year_,sum(sale_price) as Sales From df_orders
group by sub_category,year(order_date)
) 
, CTE1 as(
Select 
sub_category,
SUM(case When year_ =2022 then Sales else 0 end) as Sales_2022,
SUM(case When year_ =2023 then Sales else 0 end) as Sales_2023
from CTE
Group by sub_category
)
select top 1*, (Sales_2023-Sales_2022)*100/Sales_2022 as Growth
from CTE1
Order by (Sales_2023-Sales_2022)*100/Sales_2022 desc

