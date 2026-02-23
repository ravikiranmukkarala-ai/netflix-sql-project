select * from netflix;

select * from netflix where type = 'Movie'


/*

🔥 Scenario 1

👉 Show countries
👉 Only for Movies
👉 Where total number of Movies is greater than 3
👉 Exclude NULL countries

Output:

country

total_movies

(Use WHERE + GROUP BY + HAVING)

*/
select * from netflix;

select country,count(*) as total_movies from netflix where type = 'Movie' and country is not null group by country;


/*
 * 🔥 Scenario 2

👉 Show release_year
👉 For TV Shows only
👉 Where average release_year is greater than 2015

Output:

release_year

avg_release_year

Think carefully about grouping logic here.
 */


select * from netflix;
select release_year,avg(release_year) as avg_release_year from netflix where type = 'TV Show' group by release_year having avg(release_year) > 2015;


/*
 * 🔥 Scenario 3

👉 Show directors
👉 Who have directed more than 2 titles
👉 But only consider titles released after 2010
👉 Exclude NULL directors

Output:

director

total_titles
 */

select * from netflix;

select director,count(*) from netflix where release_year > 2010 and director is not null group by director having count(*) > 2;



/*
 * 🔥 Scenario 4

👉 Show country
👉 Total titles
👉 But only include countries where at least 1 Movie exists
👉 Exclude NULL countries

This one requires careful logic.
 */

select country,count(*) from netflix where country is not null and type='Movie' group by country having count(*) > 0;


/*
 * 🔥 Scenario 5

👉 Show rating
👉 Count of titles per rating
👉 Only include ratings where count is between 2 and 5
👉 Exclude NULL ratings
 */
select * from netflix;

select rating, count(*) from netflix where rating is not null group by rating having count(*) between 2 and 5;



/*
 * Write the correct query for:

👉 Show country
👉 Total titles
👉 Only include countries where:

Total titles > 3

AND at least 2 Movies exist
👉 Exclude NULL countries
 */
select * from netflix;
--below concept called as conditional aggregation
select country,count(*) from netflix where country is not null group by country having count(*) > 3 and sum(case when type = 'Movie' then 1 else 0 end) >= 2;



--group by mutiple columns

--Number of Movies and TV Shows per country
select * from netflix;
select type,country,count(*) from netflix group by type,country;

/*
 * 👉 Show country
👉 release_year
👉 total titles per country per release_year
👉 Exclude NULL countries

This requires GROUP BY multiple columns.
 */
select * from netflix;

select country,release_year,count(*) from netflix where type = 'Movie' and country is not null group by country,release_year order by release_year desc;

---mutiple having conditions

select * from netflix;

select country, count(*) as total_titles,avg(release_year) as avg_year from netflix 
where country is not null group by country having count(*) > 3 and avg(release_year) > 2015;


/*
 * Show director
👉 Total titles > 2
👉 AND average release_year > 2010
👉 Exclude NULL directors
 */

select * from netflix;
select director,count(*) as total_titles,avg(release_year) as avg_year from netflix 
where director is not null group by director having count(*) > 2 and avg(release_year) > 2010;


/*
 * COUNT(*) vs COUNT(grouping column has null values)
 */
select * from netflix;
select director,count(*) from netflix group by director; --here null is 12
select director,count(director) from netflix group by director;  --here null is 0


/*
 * 
 * DISTINCT inside aggregation
 * 👉 How many unique users per country?
👉 How many distinct products sold per day?
👉 How many different directors per country?
 */

select * from netflix;

select director,count(distinct director) from netflix group by director;


/*
 * Filtering BEFORE Aggregation → WHERE
 * FROM → WHERE → GROUP BY → HAVING → SELECT
 * 
 * 👉 Count Movies per country
 * 👉 Count TV Shows per country
 * 
 * Individual rows → WHERE

Aggregated values → HAVING

Existence inside group but still count everything → Conditional aggregation
 */

select * from netflix;
select type,count(type) from netflix group by type;
--but i only want movies

select type,count(type) from netflix where type='Movie' group by type;

select type,count(type) from netflix where type='TV Show' group by type;


select country, count(*) from netflix where type = 'Movie' group by country having count(*) > 3;


/*
 * conditional aggregation
 * 
 * 
 */



/*🔥 Task

Using netflix table:

👉 Show country
👉 total_titles
👉 total_movies
👉 total_tv_shows
👉 Exclude NULL countries

No HAVING condition yet.
Just calculate these three numbers per country.

This is pure conditional aggregation practice.
 * 
 */
select * from netflix;

select country,count(*) as title_count,count(case when type = 'Movie' then 1 else null end) as movie_count,
count(case when type = 'TV Show' then 1 else null end) as tv_show_count
from netflix where country is not null group by country;



/*
 * 🔥 Scenario

Using netflix table:

👉 Show country
👉 total_titles
👉 total_movies
👉 total_tv_shows
👉 Only include countries where:

total_titles > 3

AND total_movies >= total_tv_shows
👉 Exclude NULL countries
 */


select * from netflix;

select country, count(*) as total_titles, count(case when type = 'Movie' then 1 else null end) as total_movies,
count(case when type = 'TV Show' then 1 else null end) as total_tv_shows from netflix where country is not null group by country having count(title) > 3
and count(case when type = 'Movie' then 1 else null end) >= count(case when type = 'TV Show' then 1 else null end);














