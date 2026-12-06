DROP TABLE IF EXISTS netflix;

CREATE TABLE netflix
(
    show_id      VARCHAR(5),
    type         VARCHAR(10),
    title        VARCHAR(250),
    director     VARCHAR(550),
    casts        VARCHAR(1050),
    country      VARCHAR(550),
    date_added   VARCHAR(55),
    release_year INT,
    rating       VARCHAR(15),
    duration     VARCHAR(15),
    listed_in    VARCHAR(250),
    description  VARCHAR(550)
);

SELECT * FROM netflix;


1.Count the number of movies vs tv shows
SELECT 
    type,
    COUNT(*) AS total_count
FROM netflix
GROUP BY type;

2. list all movies released in a specific year (e.g 2020)

SELECT *
FROM netflix
WHERE type = 'Movie'
AND release_year = 2020;

3. find the top 5 countries with the most content on netflix---
SELECT
    country,
    COUNT(*) AS total_content
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_content DESC
LIMIT 5;

4. fIND the most common rating for movies and tv shows

SELECT
    type,
    rating,
    COUNT(*) AS total_count
FROM netflix
WHERE rating IS NOT NULL
GROUP BY type, rating
ORDER BY type, total_count DESC;


5. find the top 5 countries with the most content on netflix
  select 
  unnest (string_to_array(country,','))as new_country,
  count(show_id) as total_content
  from netflix group by new_country
  order by total_content desc limit 5;
  
select country ,unnest (string_to_array(country,',')) from netflix;

6.identify the longest movie
SELECT
    title,
    duration,
    type
FROM netflix
WHERE type = 'Movie'
ORDER BY
    CAST(REPLACE(duration, ' min', '') AS INTEGER) DESC
LIMIT 1;

7. find the content added in last 5 years

SELECT *
FROM netflix
WHERE date_added IS NOT NULL
AND TO_DATE(TRIM(date_added), 'Month DD, YYYY')
    >= CURRENT_DATE - INTERVAL '5 years';

8. find all the movie\tv shown  by director 'Rajiv chilaka '

SELECT *
FROM netflix
WHERE director ILIKE '%Rajiv Chilaka%';


9.list all tv shows with more than 5 seasons
SELECT *
FROM netflix
WHERE type = 'TV Show'
AND CAST(
    SPLIT_PART(duration, ' ', 1)
    AS INTEGER
) > 5;


10. count the number of content item in each genre

SELECT
    TRIM(unnest(string_to_array(listed_in, ','))) AS genre,
    COUNT(*) AS total_content
FROM netflix
WHERE listed_in IS NOT NULL
GROUP BY genre
ORDER BY total_content DESC;


11.list all the movies that are documentaries
SELECT *
FROM netflix
WHERE type = 'Movie'
AND listed_in ILIKE '%Documentaries%';