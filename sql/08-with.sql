-- Subqueries and WITH (with)
-- Queries inside queries, and named steps with common table expressions.

-- === movies ===

-- Step 1: A scalar subquery returns one value (the average), which the outer query compares against.
SELECT title, worldwide_gross
FROM movies
WHERE worldwide_gross > (SELECT AVG(worldwide_gross) FROM movies)
ORDER BY worldwide_gross DESC
LIMIT 10;

-- Step 2: IN with a subquery: a list of values produced by another query. Here, every airport with a route to Honolulu.
SELECT iata, city, state
FROM airports
WHERE iata IN (SELECT origin FROM routes WHERE destination = 'HNL')
ORDER BY state, city;

-- Step 3: The CTE genre_stats is built first, then queried like a table. This is easier to read than nesting subqueries.
WITH genre_stats AS (
  SELECT genre,
         COUNT(*) AS films,
         AVG(imdb_rating) AS avg_rating
  FROM movies
  WHERE genre IS NOT NULL AND imdb_rating IS NOT NULL
  GROUP BY genre
)
SELECT genre, films, ROUND(avg_rating, 2) AS avg_rating
FROM genre_stats
WHERE films >= 50
ORDER BY avg_rating DESC;

-- Step 4: Chain several CTEs with commas. Each can use the ones before it.
WITH sent AS (
  SELECT origin AS iata, SUM(flights) AS departures FROM routes GROUP BY origin
),
received AS (
  SELECT destination AS iata, SUM(flights) AS arrivals FROM routes GROUP BY destination
)
SELECT a.city, a.state, s.departures, r.arrivals
FROM sent s
JOIN received r ON r.iata = s.iata
JOIN airports a ON a.iata = s.iata
ORDER BY s.departures DESC
LIMIT 10;

-- Step 5: A recursive CTE refers to itself: a starting row, then a rule that produces the next rows until the condition stops it. Used for counters, calendars and hierarchies.
WITH RECURSIVE n(x) AS (
  SELECT 1
  UNION ALL
  SELECT x + 1 FROM n WHERE x < 10
)
SELECT x, x * x AS square
FROM n;

-- Challenge: Using a CTE, find the years in gapminder where the average life expectancy was above the overall average life expectancy of all rows. Show year and avg_life (rounded to 1 place), sorted by year.
-- Solution:
WITH yearly AS (SELECT year, AVG(life_expect) AS avg_life FROM gapminder GROUP BY year) SELECT year, ROUND(avg_life, 1) AS avg_life FROM yearly WHERE avg_life > (SELECT AVG(life_expect) FROM gapminder) ORDER BY year;
