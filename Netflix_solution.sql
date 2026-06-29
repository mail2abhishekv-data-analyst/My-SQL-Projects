--- 1.	Count the number of Movies vs TV Shows

select Type, count(type) as No_of_Content from Netflix
group by TYPE

-- 2.	Find the most common rating for movies and TV shows

select type,max(rating) as Freq_Rating from Netflix
group by type

SELECT TYPE,RATING,Freq_Rating_count,Ranking
FROM
(
select type,rating,count(*) as Freq_Rating_count,
RANK() OVER (PARTITION BY TYPE ORDER BY count(*) desc) as Ranking
from Netflix
group by type,rating
) as T1
WHERE 
	RANKING =1

-- 3. List all movies released in a specific year (e.g., 2020)

select * from Netflix
where 
	type = 'Movie'
	AND
	release_year = '2020'


--	4. Find the top 5 countries with the most content on Netflix

select top 5 c.country,count(c.country) as count_ from Netflix
cross apply (select value as country from string_split (country,',')) c
group by c.country 
order by count_ desc

--	5. Identify the longest movie

select * from Netflix
	where type = 'Movie'
	AND
	duration = (select max(duration) from Netflix) -- Question mark

--	6. Find content added in the last 7 years


SELECT *, DATEDIFF(YEAR,convert(date,date_added,101),cast(getdate() as DATE )) as AGE from netflix
where DATEDIFF(YEAR,convert(date,date_added,101),cast(getdate() as DATE ))<=7

--	7. Find all the movies/TV shows by director 'Rajiv Chilaka'!

select * from netflix
where director like '%Rajiv Chilaka%'


--	8. List all TV shows with more than 5 seasons

WITH my_CTE as 
(
	SELECT *, LEFT(duration, CHARINDEX(' ', duration + ' ') -1)as No_seasons from netflix
	where type = 'TV SHOW'
)
select * From my_CTE
where No_seasons>=5

--	9. Count the number of content items in each genre

select l.listed_in,count(l.listed_in) as count_ from Netflix
cross apply (select value as listed_in from string_split (listed_in,',')) l
group by l.listed_in
order by count_ desc

--	10.Find each year and the average numbers of content release in India on netflix. 
--		return top 5 year with highest avg content release!


select top 5
YEAR(CAST(date_added as DATE)) as Year_,
COUNT(*) as total_content,
ROUND(
cast(count(*) as numeric)/(select count(*) from netflix where country LIKE '%India%') * 100,2) as avg_content
from netflix
where country LIKE '%India%'
group by YEAR(CAST(date_added as DATE))
order by avg_content desc


--	11. List all movies that are documentaries

select * from netflix
where listed_in like '%Documentaries%'

--	12. Find all content without a director

select * from netflix
where director IS NULL

--	13. Find how many movies actor 'Salman Khan' appeared in last 10 years!

select * from netflix
where cast LIKE '%Salman Khan%'
and YEAR(CAST(GETDATE() as date)) - release_year <= 12

--	14. Find the top 10 actors who have appeared in the highest number of movies produced in India.
select * from netflix
where country LIKE '%INDIA%'

select top 10 l.cast,count(l.cast) as count_ from Netflix
cross apply (select value as cast from string_split (cast,',')) l
where country LIKE '%India%'
group by l.cast
order by count_ desc

-- 15.
--	Categorize the content based on the presence of the keywords 'kill' and 'violence' in 
--	the description field. Label content containing these keywords as 'Bad' and all other 
--	content as 'Good'. Count how many items fall into each category.

WITH New_CTE
as 
(
SELECT *,
	CASE
	WHEN description LIKE '%kill%' OR
	description LIKE '%violence%' THEN 'Bad Content'
	ELSE 'Good Content' 
	END Category
from netflix
)
select category, count(category) as content_type from New_CTE
group by Category

