--1 Movies vs TV Shows count
select type,COUNT(*) as total
from netflix_titles 
group by type;

--2 Which are the Top 10 countries producing the most content?
 select top 10 country,count(*) as total 
 from netflix_titles
 group by country
 order by total desc

 --3 What are the most common ratings?
 select top 5 rating,count(*) as most_common_rating 
 From netflix_titles
 group by rating
 order by most_common_rating desc;

 --4 How many titles were added each year?
 select top 5 YEAR(date_added) as title_added,count(*) as total_title
 from netflix_titles
group by date_added
order by title_added desc;

--5  Which are the Top 10 directors by number of titles?
 select top 10 director,count(*) as total 
 from netflix_titles
 where director is not null and director <> 'unknown'
 group by director
 order by total desc
 
--6  Which are the longest movies (by minutes)?
 select title, duration_minutes as longest_movie
 from netflix_titles where type = 'Movie'
group by title, duration_minutes
order by duration_minutes desc;

--7  Which TV Shows have the most seasons?
select top 5 title,duration_seasons 
from netflix_titles where type = 'TV Show'
order by duration_seasons desc

--8 What are the Top 10 genres (listed_in) by number of titles?
select top 10 listed_in,count(*) as total_listed 
 from netflix_titles
 where listed_in is not null and listed_in <> 'unknown'
 group by listed_in
 order by total_listed desc

 --9 Which year had the most releases (release_year)?
 select top 10 release_year as release_year,count(*) as release_total
 from netflix_titles
 group by release_year
 order by release_total desc

--10  How many titles exist for each rating & type combination?
select top 10 rating,type,count(title) as total_tile 
from netflix_titles
group  by rating,type
order by total_tile desc

--11  Which actors appear most frequently?
with Actorlist as (
select TRIM(value) as actor 
from netflix_titles
cross apply string_split(cast, ',')
where cast is not null and cast <> 'unknown'
)
select actor ,count(*) as total_appearance
From Actorlist
group by actor 
order by total_appearance desc;

--12 Which countries have the highest number of TV Shows only?
 select top 5 country, count(*) as longest_tv_show
 from netflix_titles where type = 'TV Show'
 and country is not null and country <> 'unknown'
group by country
order by longest_tv_show desc;

--13 Which countries have the highest number of Movies only?
 select top 5 country, count(*) as longest_movies
 from netflix_titles where type = 'Movie'
 and country is not null and country <> 'unknown'
group by country
order by longest_movies desc;

--14 How many titles were added in the last 5 years?
 select top 5   YEAR(date_added) as title_added,count(*) as total_title
 from netflix_titles
 where date_added > DATEADD(YEAR,-5,getdate())
group by date_added
order by title_added desc;

--15 Which are the Top 5 longest-running TV Shows by seasons?
select top 5 title,date_added, duration_seasons as long_tv_show
from netflix_titles
where type = 'TV Show'
order by long_tv_show desc,date_added DESC;

--16  Which directors work with the most different actors?
with directors_work__actor as (
select director, TRIM(value) as actor 
from netflix_titles
cross apply string_split(cast,',')
where cast is not null and cast <> 'unknown'
and director is not null and director <> 'unknown'
)
select director,COUNT(distinct actor) as unqie_actor
from directors_work__actor
group by director
order by unqie_actor desc;

--17  Average duration of movies per country
select top 10 AVG(duration_minutes) as avg_movie , country  
from netflix_titles
where type = 'Movie'
 and duration_minutes is not null and duration_minutes <> 0
group by country 
order by avg_movie desc

--18   Which country has the highest proportion of TV Shows vs. Movies?
with country_coun as (
select country,
SUM(case when type = 'Movie' then 1 else 0 end) as movie_count,
SUM(case when type = 'TV Show' then 1 else 0 end) as show_count
from netflix_titles 
where country is not null and country <> 'unknown'
group by type,country
)

select top 10 country,movie_count,show_count,CAST(show_count as float) / nullif(movie_count,0) as movie_tv_ratio 
from country_coun
ORDER BY movie_tv_ratio DESC;

--19 Most popular actor-director collaborations?
with  directors_work__actor as (
select director, TRIM(value) as actor 
from netflix_titles
cross apply string_split(cast,',')
where cast is not null and cast <> 'unknown'
and director is not null and director <> 'unknown'
)
select top 10 director,actor,COUNT(*) as collab
from directors_work__actor
group by director,actor
order by collab desc;

--20  Monthly trends of content added in the last 3 years
select YEAR(date_added) as title_added,month(date_added) as month_title_added,count(*) as total_title
 from netflix_titles
 where date_added > DATEADD(YEAR,-3,getdate())
group by YEAR(date_added),month(date_added)
order by title_added desc ,month_title_added desc;

--21 Which genres dominate in specific countries
with genre_country as (
select country,TRIM(value) as genre
from netflix_titles
cross apply string_split(listed_in,',')
where listed_in is not null and listed_in <> 'unknown'
and country is not null and country <> 'unknown'
),genre_count as (
select genre,country,count(*) as total
from genre_country
group by genre,country
),
genre_rank as (
select genre,country,total,
ROW_NUMBER()over(partition by country order by total desc) as rank
from genre_count
)
select genre,country,total
from genre_rank
where rank =1 
order by total desc

--22  How many multi-country productions are there?
SELECT COUNT(*) AS multi_country_count
FROM netflix_titles
WHERE country LIKE '%,%';

--23 Longest gap between a director's first and last release
select top 10 director ,MIN(release_year) as first_release,max(release_year) as last_release,
 MAX(release_year) - MIN(release_year) AS year_gap
from netflix_titles
where director is not null and director <> 'unknown'
group by director
order by director desc


