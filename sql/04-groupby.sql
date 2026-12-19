-- Aggregates and GROUP BY (groupby)
-- Collapse many rows into summaries, the SQL version of a pivot table.

-- === weather ===

-- Step 1: COUNT(*) counts rows. With no GROUP BY the whole table is one group.
SELECT COUNT(*) AS days
FROM weather;

-- Step 2: Several aggregates in one SELECT. They ignore NULLs.
SELECT COUNT(*) AS days,
       ROUND(AVG(temp_max), 1) AS avg_max,
       MIN(temp_min) AS coldest_night,
       MAX(rain_mm) AS wettest_day
FROM weather;

-- Step 3: One row per weather condition. Every selected column must be grouped or aggregated.
SELECT conditions, COUNT(*) AS days
FROM weather
GROUP BY conditions;

-- Step 4: strftime pulls a part out of a date: '%Y' is the year. You can GROUP BY the alias.
SELECT strftime('%Y', date) AS year,
       ROUND(SUM(rain_mm)) AS total_rain_mm,
       ROUND(AVG(temp_max), 1) AS avg_max
FROM weather
GROUP BY year
ORDER BY year;

-- Step 5: Group by month across all five years to see the Sunshine Coast's seasons. Dividing the rain total by 5 gives an average year.
SELECT strftime('%m', date) AS month,
       ROUND(AVG(temp_max), 1) AS avg_max,
       ROUND(AVG(temp_min), 1) AS avg_min,
       ROUND(SUM(rain_mm) / 5.0) AS avg_rain_mm
FROM weather
GROUP BY month
ORDER BY month;

-- Challenge: Find the average daily sunshine_hours for each month of the year (01 to 12), rounded to 1 decimal place. Name the columns month and avg_sun, sorted by month.
-- Solution:
SELECT strftime('%m', date) AS month, ROUND(AVG(sunshine_hours), 1) AS avg_sun FROM weather GROUP BY month ORDER BY month;

-- === penguins ===

-- Step 1: COUNT(*) counts rows. With no GROUP BY the whole table is one group.
SELECT COUNT(*) AS penguins
FROM penguins;

-- Step 2: Aggregates ignore NULLs. Several can sit in one SELECT.
SELECT COUNT(*) AS n,
       ROUND(AVG(body_mass_g), 0) AS avg_mass,
       MIN(body_mass_g) AS lightest,
       MAX(body_mass_g) AS heaviest
FROM penguins;

-- Step 3: One row per species. Every column in SELECT must either be in GROUP BY or be inside an aggregate.
SELECT species, COUNT(*) AS n
FROM penguins
GROUP BY species;

-- Step 4: Group by two columns for one row per combination, like putting two fields in a pivot table.
SELECT species, island,
       COUNT(*) AS n,
       ROUND(AVG(body_mass_g), 0) AS avg_mass
FROM penguins
GROUP BY species, island
ORDER BY species, n DESC;

-- Challenge: Find the average flipper_length_mm for each species, rounded to 1 decimal. Name it avg_flipper.
-- Solution:
SELECT species, ROUND(AVG(flipper_length_mm), 1) AS avg_flipper FROM penguins GROUP BY species;

-- === movies ===

-- Step 1: The whole table is one group.
SELECT COUNT(*) AS films
FROM movies;

-- Step 2: COUNT(*) counts rows; COUNT(column) counts only non-NULL values. Compare films with rated.
SELECT COUNT(*) AS films,
       COUNT(imdb_rating) AS rated,
       ROUND(AVG(imdb_rating), 2) AS avg_rating,
       MAX(worldwide_gross) AS biggest_gross
FROM movies;

-- Step 3: One row per rating, including a NULL group for unrated films.
SELECT mpaa_rating, COUNT(*) AS films
FROM movies
GROUP BY mpaa_rating;

-- Step 4: Films and average rating by genre.
SELECT genre, COUNT(*) AS films, ROUND(AVG(imdb_rating), 2) AS avg_rating
FROM movies
WHERE genre IS NOT NULL
GROUP BY genre
ORDER BY films DESC;

-- Challenge: Count the films released in each year. Use SUBSTR(release_date, 1, 4) to get the year. Show year and films, sorted by year, and skip films with no release_date.
-- Solution:
SELECT SUBSTR(release_date, 1, 4) AS year, COUNT(*) AS films FROM movies WHERE release_date IS NOT NULL GROUP BY year ORDER BY year;

-- === gapminder ===

-- Step 1: COUNT(DISTINCT ...) counts different values.
SELECT COUNT(*) AS rows_, COUNT(DISTINCT country) AS countries
FROM gapminder;

-- Step 2: Overall averages across all years.
SELECT ROUND(AVG(life_expect), 1) AS avg_life,
       MAX(pop) AS biggest_pop
FROM gapminder;

-- Step 3: One row per year. Try the line chart.
SELECT year, ROUND(AVG(life_expect), 1) AS avg_life
FROM gapminder
GROUP BY year
ORDER BY year;

-- Step 4: WHERE narrows to 2005 first, then GROUP BY bundles by cluster.
SELECT cluster,
       COUNT(*) AS countries,
       ROUND(AVG(life_expect), 1) AS avg_life
FROM gapminder
WHERE year = 2005
GROUP BY cluster
ORDER BY cluster;

-- Challenge: For each year find the average fertility, rounded to 2 decimal places. Name it avg_fertility and sort by year.
-- Solution:
SELECT year, ROUND(AVG(fertility), 2) AS avg_fertility FROM gapminder GROUP BY year ORDER BY year;

-- === countries ===

-- Step 1: How many countries and territories have an ISO code: 249.
SELECT COUNT(*) AS countries
FROM countries;

-- Step 2: COUNT(column) counts only non-NULL values. Most rows have no intermediate region, so that count is much smaller.
SELECT COUNT(*) AS total,
       COUNT(region) AS with_region,
       COUNT(intermediate_region) AS with_intermediate
FROM countries;

-- Step 3: One row per region. The NULL group holds the two with no region.
SELECT region, COUNT(*) AS countries
FROM countries
GROUP BY region
ORDER BY countries DESC;

-- Step 4: Sub-regions, biggest first.
SELECT sub_region, COUNT(*) AS countries
FROM countries
GROUP BY sub_region
ORDER BY countries DESC
LIMIT 8;

-- Challenge: Count the countries in each region, but only show regions with at least 50 countries. Show region and countries, most first.
-- Solution:
SELECT region, COUNT(*) AS countries FROM countries GROUP BY region HAVING COUNT(*) >= 50 ORDER BY countries DESC;

-- === cities ===

-- Step 1: COUNT(*) counts rows: 34,298 cities with at least 15,000 people.
SELECT COUNT(*) AS cities
FROM cities;

-- Step 2: Aggregates summarise the whole table when there is no GROUP BY.
SELECT COUNT(*) AS cities,
       ROUND(AVG(population)) AS avg_population,
       MIN(population) AS smallest,
       MAX(population) AS largest
FROM cities;

-- Step 3: One row per country, with the countries that have the most cities first.
SELECT country, COUNT(*) AS cities
FROM cities
GROUP BY country
ORDER BY cities DESC
LIMIT 10;

-- Step 4: SUM adds up the population of every city in each country.
SELECT country, SUM(population) AS people_in_cities
FROM cities
GROUP BY country
ORDER BY people_in_cities DESC
LIMIT 10;

-- Challenge: Count the cities in each US state. Use only rows where country is US and group by admin1_code (the state). Show admin1_code and cities.
-- Solution:
SELECT admin1_code, COUNT(*) AS cities FROM cities WHERE country = 'US' GROUP BY admin1_code;

-- === airports / Australia ===

-- Step 1: How many rows match. With no GROUP BY the whole filtered table is one group.
SELECT COUNT(*) AS airports
FROM airports
WHERE country = 'Australia';

-- Step 2: Several aggregates in one SELECT.
SELECT MIN(latitude) AS southmost,
       MAX(latitude) AS northmost,
       ROUND(AVG(latitude), 2) AS avg_latitude
FROM airports
WHERE country = 'Australia';

-- Step 3: WHERE filters rows first, then GROUP BY makes one row per state.
SELECT state, COUNT(*) AS airports
FROM airports
WHERE country = 'Australia'
GROUP BY state
ORDER BY airports DESC;

-- Step 4: Two aggregates per group, sorted by the second.
SELECT state, COUNT(*) AS airports, ROUND(AVG(latitude), 1) AS avg_latitude
FROM airports
WHERE country = 'Australia'
GROUP BY state
ORDER BY avg_latitude DESC
LIMIT 8;

-- Challenge: Find the 3 states with the most airports in Australia. Show state and airports (the count), biggest first.
-- Solution:
SELECT state, COUNT(*) AS airports FROM airports WHERE country = 'Australia' GROUP BY state ORDER BY airports DESC LIMIT 3;

-- === airports / USA ===

-- Step 1: How many rows match. With no GROUP BY the whole filtered table is one group.
SELECT COUNT(*) AS airports
FROM airports
WHERE country = 'USA';

-- Step 2: Several aggregates in one SELECT.
SELECT MIN(latitude) AS southmost,
       MAX(latitude) AS northmost,
       ROUND(AVG(latitude), 2) AS avg_latitude
FROM airports
WHERE country = 'USA';

-- Step 3: WHERE filters rows first, then GROUP BY makes one row per state.
SELECT state, COUNT(*) AS airports
FROM airports
WHERE country = 'USA'
GROUP BY state
ORDER BY airports DESC;

-- Step 4: Two aggregates per group, sorted by the second.
SELECT state, COUNT(*) AS airports, ROUND(AVG(latitude), 1) AS avg_latitude
FROM airports
WHERE country = 'USA'
GROUP BY state
ORDER BY avg_latitude DESC
LIMIT 8;

-- Challenge: Find the 3 states with the most airports in the USA. Show state and airports (the count), biggest first.
-- Solution:
SELECT state, COUNT(*) AS airports FROM airports WHERE country = 'USA' GROUP BY state ORDER BY airports DESC LIMIT 3;

-- === airports / UK ===

-- Step 1: How many rows match. With no GROUP BY the whole filtered table is one group.
SELECT COUNT(*) AS airports
FROM airports
WHERE country = 'UK';

-- Step 2: Several aggregates in one SELECT.
SELECT MIN(latitude) AS southmost,
       MAX(latitude) AS northmost,
       ROUND(AVG(latitude), 2) AS avg_latitude
FROM airports
WHERE country = 'UK';

-- Step 3: WHERE filters rows first, then GROUP BY makes one row per state.
SELECT state, COUNT(*) AS airports
FROM airports
WHERE country = 'UK'
GROUP BY state
ORDER BY airports DESC;

-- Step 4: Two aggregates per group, sorted by the second.
SELECT state, COUNT(*) AS airports, ROUND(AVG(latitude), 1) AS avg_latitude
FROM airports
WHERE country = 'UK'
GROUP BY state
ORDER BY avg_latitude DESC
LIMIT 8;

-- Challenge: Find the average latitude of airports in each state of the UK, rounded to 1 decimal. Name it avg_latitude.
-- Solution:
SELECT state, ROUND(AVG(latitude), 1) AS avg_latitude FROM airports WHERE country = 'UK' GROUP BY state;
