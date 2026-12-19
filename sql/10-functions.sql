-- Functions (functions)
-- Scalar functions change each value. Aggregate functions summarise many rows into one.

-- === movies ===

-- Step 1: Scalar text functions work on one value at a time. UPPER changes case, LENGTH counts characters, and SUBSTR(text, start, count) takes a piece, counting from 1. SQL Server calls it SUBSTRING, and LENGTH is LEN there.
SELECT DISTINCT genre,
       UPPER(genre) AS upper_name,
       LENGTH(genre) AS letters,
       SUBSTR(genre, 1, 3) AS short_name
FROM movies
WHERE genre IS NOT NULL;

-- Step 2: Scalar number functions. ROUND(x, 1) keeps one decimal place and ABS drops a minus sign. Every day still gets its own row: the row count is unchanged.
SELECT date, temp_max,
       ROUND(temp_max * 9.0 / 5 + 32, 1) AS temp_f,
       ROUND(ABS(temp_max - temp_min), 1) AS daily_range
FROM weather
WHERE date >= '2025-01-01'
  AND date < '2025-02-01';

-- Step 3: A scalar function can sit anywhere a value can: here the result is named with AS and used to sort. You could also filter with WHERE LENGTH(title) > 40.
SELECT title, LENGTH(title) AS title_length
FROM movies
ORDER BY title_length DESC
LIMIT 10;

-- Step 4: REPLACE swaps one piece of text for another, and TRIM removes spaces from both ends. Neither changes the stored data. They only change what the query returns.
SELECT title,
       REPLACE(title, 'Star Wars', 'SW') AS short_title,
       TRIM('   padded   ') AS trimmed
FROM movies
WHERE title = 'Star Wars Ep. I: The Phantom Menace';

-- Step 5: Aggregate functions collapse the whole table into one row. COUNT(*) counts every row, but COUNT(director) skips the rows where director is NULL, and so do SUM, AVG, MIN and MAX. COUNT(DISTINCT x) counts different values.
SELECT COUNT(*) AS films,
       COUNT(director) AS with_director,
       COUNT(DISTINCT genre) AS genres,
       ROUND(SUM(worldwide_gross) / 1000000000.0, 1) AS total_gross_billions,
       ROUND(AVG(imdb_rating), 2) AS average_rating,
       MIN(release_date) AS earliest,
       MAX(worldwide_gross) AS biggest_gross
FROM movies;

-- Step 6: With GROUP BY, an aggregate calculates once per group instead of once for the whole table. That gives one row per genre.
SELECT genre,
       COUNT(*) AS films,
       ROUND(AVG(imdb_rating), 1) AS avg_rating,
       MAX(imdb_rating) AS best_rating
FROM movies
WHERE genre IS NOT NULL
GROUP BY genre;

-- Step 7: GROUP_CONCAT joins the values of a group into one piece of text. It is STRING_AGG in PostgreSQL and SQL Server, LISTAGG in Oracle, and GROUP_CONCAT in MySQL.
SELECT genre,
       GROUP_CONCAT(DISTINCT mpaa_rating) AS ratings_used
FROM movies
WHERE genre IS NOT NULL
  AND mpaa_rating IS NOT NULL
GROUP BY genre;

-- Step 8: Functions nest. The scalar function strftime pulls the year out of each date, then the aggregate AVG works per year. Other databases use YEAR(date) or EXTRACT(YEAR FROM date) instead of strftime.
SELECT strftime('%Y', date) AS year,
       ROUND(AVG(temp_max), 1) AS avg_max
FROM weather
GROUP BY strftime('%Y', date);

-- Step 9: A scalar function can wrap an aggregate. The database works from the inside out: AVG first, then the division, then ROUND.
SELECT genre,
       ROUND(AVG(worldwide_gross) / 1000000.0, 1) AS avg_millions
FROM movies
WHERE genre IS NOT NULL
  AND worldwide_gross IS NOT NULL
GROUP BY genre;

-- Challenge: For each genre in movies (ignore rows where genre is NULL), show the genre in capital letters (call it genre) and the average imdb_rating rounded to 1 decimal place (call it avg_rating). Sort by genre.
-- Solution:
SELECT UPPER(genre) AS genre, ROUND(AVG(imdb_rating), 1) AS avg_rating FROM movies WHERE genre IS NOT NULL GROUP BY genre ORDER BY genre;
