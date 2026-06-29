select * from blinkit_data

--- first we have to do data cleaning 
-- first row Item Fat content
select distinct(Item_Fat_Content) from blinkit_data

-- we will update low fat and lf to Low Fat and reg to Regular

Update blinkit_data
SET Item_Fat_Content =
	CASE
	WHEN Item_Fat_Content in ('low fat','LF') THEN 'Low Fat'
	WHEN Item_Fat_Content = 'reg' THEN 'Regular'
	ELSE Item_Fat_Content
END

-- KPI’s Requirements 

-- 1. Total Sales: The overall revenue generated from all items sold.

SELECT sum(total_sales) as Total_sales from blinkit_data -- simple querry but lengthy output
-- but if we want to see the output in simple 

SELECT CAST(sum(total_sales)/1000000 as decimal (10,2)) as Total_sales_in_Millions from blinkit_data

SELECT concat(CAST(sum(total_sales)/1000000 as decimal (10,2)) , ' Millions') as Total_sales from blinkit_data

-- 2. Average Sales: The average revenue per sale.

SELECT AVG(total_sales) as Average_sales from blinkit_data

SELECT CAST(AVG(total_sales) AS decimal (10,1)) as AVERAGE_SALES from blinkit_data

-- 3. Number of Items: The total count of different items sold.
select COUNT(*) AS TOTAL_NO_ITEMS from blinkit_data


-- 4. Average Rating: The average customer rating for items sold. 

SELECT CAST(AVG(Rating) as DECIMAL (10,2)) as AVERAGE_RATING from blinkit_data

--- Granular Requirements

-- 1. Total Sales by Fat Content:
--		Objective: Analyze the impact of fat content on total sales.
--		Additional KPI Metrics: Assess how other KPIs (Average Sales, Number of Items, Average Rating) vary with fat content.

select Item_Fat_Content,
CAST(sum(total_Sales) as decimal(10,2)) as Total_Sales from blinkit_data
group by Item_Fat_Content -- Total Sales by Fat Content

select Item_Fat_Content,
CAST(AVG(total_Sales) as decimal(10,2)) as Avg_sales from blinkit_data
group by Item_Fat_Content -- Average Sales by Fat Content

select Item_Fat_Content,
COUNT(item_fat_content) as Item_count from blinkit_data
group by Item_Fat_Content -- Count of Items by Fat content

select Item_Fat_Content,
CAST(AVG(Rating) as decimal(10,2)) as Avg_rating from blinkit_data
group by Item_Fat_Content -- Average Rating by Fat Content

-- All Above criteria in one querry
select Item_Fat_Content,
	CAST(sum(total_Sales) as decimal(10,2)) as Total_Sales,
	CAST(AVG(total_Sales) as decimal(10,2)) as Avg_sales,
	COUNT(item_fat_content) as Item_count,
	CAST(AVG(Rating) as decimal(10,2)) as Avg_rating
from blinkit_data
group by Item_Fat_Content
-- 
select Item_Fat_Content,
	concat(CAST(sum(total_Sales)/1000 as decimal(10,2)),' Thousands') as Total_Sales_in_Thousands,
	CAST(AVG(total_Sales) as decimal(10,2)) as Avg_sales,
	COUNT(item_fat_content) as Item_count,
	CAST(AVG(Rating) as decimal(10,2)) as Avg_rating
from blinkit_data
group by Item_Fat_Content
order by Total_Sales_in_Thousands desc

select * from blinkit_data
-- 2. Total Sales by Item Type:
--		Objective: Identify the performance of different item types in terms of total sales.
--		Additional KPI Metrics: Assess how other KPIs (Average Sales, Number of Items, Average Rating) vary with fat content.

select Item_Type,
concat(CAST(sum(total_Sales)/1000 as decimal(10,2)),' Thousands') as Total_Sales_in_Th from blinkit_data
group by Item_Type -- Total Sales by Item Type
order by Total_Sales_in_Th

select Item_Type,
CAST(AVG(total_Sales) as decimal(10,2)) as Avg_sales from blinkit_data
group by Item_Type -- Average Sales by Fat Content

select Item_Type,
COUNT(item_fat_content) as Item_count from blinkit_data
group by Item_Type -- Count of Items by Fat content

select Item_Type,
CAST(AVG(Rating) as decimal(10,2)) as Avg_rating from blinkit_data
group by Item_Type -- Average Rating by Fat Content

select Item_Type,
	CAST(sum(total_Sales)/1000 as decimal(10,2)) as Total_Sales_in_Thousands,
	CAST(AVG(total_Sales) as decimal(10,2)) as Avg_sales,
	COUNT(item_fat_content) as Item_count,
	CAST(AVG(Rating) as decimal(10,2)) as Avg_rating
from blinkit_data
group by Item_Type
order by Total_Sales_in_Thousands desc

-- 3. Fat Content by Outlet for Total Sales:
--		Objective: Compare total sales across different outlets segmented by fat content.
--		Additional KPI Metrics: Assess how other KPIs (Average Sales, Number of Items, Average Rating) vary with fat content.
-- select * from blinkit_data

SELECT Outlet_Location_Type,
	ISNULL([Low Fat],0) as Low_Fat,
	ISNULL([Regular],0) as Regular
from
(
	select Outlet_Location_Type,Item_Fat_Content,
	cast(sum(total_sales) as decimal (10,2)) as Total_sales
	from blinkit_data
	group by Outlet_Location_Type,Item_Fat_Content
) as SourceTable 
PIVOT
(
	sum(Total_Sales)
	for Item_Fat_Content in ([Low Fat],[Regular])
) as PIVOTTABLE 
order by Outlet_Location_Type
-- The above querry will give us the total sales as a pivot table based on outlet location type byfurcated with Item fat content

-- 
SELECT Outlet_Location_Type,
	ISNULL([Low Fat],0) as Low_Fat,
	ISNULL([Regular],0) as Regular
from
(
	select Outlet_Location_Type,Item_Fat_Content,
	cast(avg(total_sales) as decimal (10,2)) as avg_sales
	from blinkit_data
	group by Outlet_Location_Type,Item_Fat_Content
) as SourceTable 
PIVOT
(
	avg(avg_sales) 
	for Item_Fat_Content in ([Low Fat],[Regular])
) as PIVOTTABLE 
order by Outlet_Location_Type
-- The above querry will give us the Average sales as a pivot table based on outlet location type byfurcated with Item fat content

SELECT Outlet_Location_Type,
	ISNULL([Low Fat],0) as Low_Fat,
	ISNULL([Regular],0) as Regular
from
(
	select Outlet_Location_Type,Item_Fat_Content,
	count(Item_Identifier) as No_of_items
	from blinkit_data
	group by Outlet_Location_Type,Item_Fat_Content
) as SourceTable 
PIVOT
(
	sum(no_of_items)
	for Item_Fat_Content in ([Low Fat],[Regular])
) as PIVOTTABLE 
order by Outlet_Location_Type

-- The above querry will give us the count of total items as a pivot table based on outlet location type byfurcated with Item fat content

SELECT Outlet_Location_Type,
	ISNULL([Low Fat],0) as Low_Fat,
	ISNULL([Regular],0) as Regular
from
(
	select Outlet_Location_Type,Item_Fat_Content,
	cast(avg(Rating) as decimal (10,2)) as avg_rating
	from blinkit_data
	group by Outlet_Location_Type,Item_Fat_Content
) as SourceTable 
PIVOT
(
	avg(avg_rating)
	for Item_Fat_Content in ([Low Fat],[Regular])
) as PIVOTTABLE 
order by Outlet_Location_Type

-- The above querry will give us the average rating of total items as a pivot table based on outlet location type byfurcated with Item fat content
--	4. Total Sales by Outlet Establishment:
--		Objective: Evaluate how the age or type of outlet establishment influences total sales.
select Outlet_Establishment_Year,
	CAST(sum(total_Sales)/1000 as decimal(10,2)) as Total_Sales_in_Thousands,
	CAST(AVG(total_Sales) as decimal(10,2)) as Avg_sales,
	COUNT(item_fat_content) as Item_count,
	CAST(AVG(Rating) as decimal(10,2)) as Avg_rating
from blinkit_data
group by Outlet_Establishment_Year
order by Outlet_Establishment_Year 
select * from blinkit_data
-- 5. Percentage of Sales by Outlet Size:
--		Objective: Analyze the correlation between outlet size and total sales.

SELECT 
    Outlet_Size, 
    CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit_data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC

-- 6. Sales by Outlet Location:
--		Objective: Assess the geographic distribution of sales across different locations.

select Outlet_Location_Type,
	CAST(sum(total_Sales)/1000 as decimal(10,2)) as Total_Sales_in_Thousands,
	CAST(AVG(total_Sales) as decimal(10,2)) as Avg_sales,
	COUNT(item_fat_content) as Item_count,
	CAST(AVG(Rating) as decimal(10,2)) as Avg_rating
from blinkit_data
group by Outlet_Location_Type
order by Outlet_Location_Type 

-- 7. All Metrics by Outlet Type:
--		Objective: Provide a comprehensive view of all key metrics (Total Sales, Average Sales, Number of
--		Items, Average Rating and % of sales) broken down by different outlet types.

select Outlet_Type,
	CAST(sum(total_Sales)/1000 as decimal(10,2)) as Total_Sales_in_Thousands,
	CAST(AVG(total_Sales) as decimal(10,2)) as Avg_sales,
	COUNT(item_fat_content) as Item_count,
	CAST(AVG(Rating) as decimal(10,2)) as Avg_rating,
	CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
from blinkit_data
group by Outlet_Type
order by Outlet_Type 