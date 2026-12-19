-- ORDER BY and LIMIT (orderby)
-- Sort the result, and keep just the top few rows.

-- === weather ===

-- Step 1: DESC is high to low. ASC (the default) is low to high.
SELECT date, temp_max
FROM weather
ORDER BY temp_max DESC;

-- Step 2: A top-10 list of the hottest days. The sort matters because LIMIT keeps the first rows.
SELECT date, temp_max
FROM weather
ORDER BY temp_max DESC
LIMIT 10;

-- Step 3: Sort by several columns. Ties in the first column are broken by the next.
SELECT date, conditions, rain_mm
FROM weather
ORDER BY conditions ASC, rain_mm DESC
LIMIT 12;

-- Step 4: OFFSET skips rows first. This is page 2 of the hottest days.
SELECT date, temp_max
FROM weather
ORDER BY temp_max DESC
LIMIT 10 OFFSET 10;

-- Challenge: Find the 5 wettest days. Show date and rain_mm, wettest first.
-- Solution:
SELECT date, rain_mm FROM weather ORDER BY rain_mm DESC LIMIT 5;

-- === penguins ===

-- Step 1: Heaviest first. Penguins with no weight (NULL) sort last when DESC in SQLite.
SELECT species, island, body_mass_g
FROM penguins
ORDER BY body_mass_g DESC;

-- Step 2: The ten heaviest.
SELECT species, island, body_mass_g
FROM penguins
ORDER BY body_mass_g DESC
LIMIT 10;

-- Step 3: Species A to Z, heaviest first within each.
SELECT species, island, body_mass_g
FROM penguins
WHERE body_mass_g IS NOT NULL
ORDER BY species ASC, body_mass_g DESC
LIMIT 12;

-- Step 4: Page 2.
SELECT species, island, body_mass_g
FROM penguins
ORDER BY body_mass_g DESC
LIMIT 10 OFFSET 10;

-- Challenge: Find the 3 penguins with the longest beaks. Show species and beak_length_mm, longest first.
-- Solution:
SELECT species, beak_length_mm FROM penguins ORDER BY beak_length_mm DESC LIMIT 3;

-- === movies ===

-- Step 1: DESC is high to low. ASC (the default) is low to high.
SELECT title, worldwide_gross
FROM movies
ORDER BY worldwide_gross DESC;

-- Step 2: A top-10 list. Now the order matters because LIMIT keeps the first rows.
SELECT title, worldwide_gross
FROM movies
ORDER BY worldwide_gross DESC
LIMIT 10;

-- Step 3: Sort by several columns. Ties in the first column are broken by the next.
SELECT title, genre, imdb_rating
FROM movies
WHERE genre IS NOT NULL AND imdb_rating IS NOT NULL
ORDER BY genre ASC, imdb_rating DESC
LIMIT 12;

-- Step 4: OFFSET skips rows first. This is page 2 of a top-10 list.
SELECT title, worldwide_gross
FROM movies
ORDER BY worldwide_gross DESC
LIMIT 10 OFFSET 10;

-- Challenge: List the 5 longest movies: show title and running_time_min, longest first.
-- Solution:
SELECT title, running_time_min FROM movies WHERE running_time_min IS NOT NULL ORDER BY running_time_min DESC LIMIT 5;

-- === gapminder ===

-- Step 1: Biggest populations first.
SELECT country, year, pop
FROM gapminder
ORDER BY pop DESC;

-- Step 2: Top ten country-years by population.
SELECT country, year, pop
FROM gapminder
ORDER BY pop DESC
LIMIT 10;

-- Step 3: Within each cluster, the longest-lived countries first.
SELECT country, cluster, life_expect
FROM gapminder
WHERE year = 2005
ORDER BY cluster ASC, life_expect DESC;

-- Step 4: Page 2 of the list.
SELECT country, year, pop
FROM gapminder
ORDER BY pop DESC
LIMIT 10 OFFSET 10;

-- Challenge: Find the 3 lowest life expectancies ever recorded. Show country, year and life_expect, lowest first.
-- Solution:
SELECT country, year, life_expect FROM gapminder ORDER BY life_expect ASC LIMIT 3;

-- === countries ===

-- Step 1: Alphabetical by name. Accented names like Åland sort by the database's collation rules, which can differ between databases.
SELECT name, iso3
FROM countries
ORDER BY name;

-- Step 2: The last ten by three-letter code, in reverse.
SELECT name, iso3
FROM countries
ORDER BY iso3 DESC
LIMIT 10;

-- Step 3: Region first, then name within each region.
SELECT region, name
FROM countries
WHERE region IS NOT NULL
ORDER BY region ASC, name ASC
LIMIT 12;

-- Step 4: OFFSET skips the first ten: this is page 2.
SELECT name, iso3
FROM countries
ORDER BY iso3
LIMIT 10 OFFSET 10;

-- Challenge: Find the 5 countries with the alphabetically last three-letter codes. Show name and iso3, last code first.
-- Solution:
SELECT name, iso3 FROM countries ORDER BY iso3 DESC LIMIT 5;

-- === cities ===

-- Step 1: DESC is high to low, so the biggest cities come first. ASC (the default) is low to high.
SELECT name, country, population
FROM cities
ORDER BY population DESC;

-- Step 2: A top-10 list. Now the order matters because LIMIT keeps the first rows.
SELECT name, country, population
FROM cities
ORDER BY population DESC
LIMIT 10;

-- Step 3: Sort by several columns. Ties in the first column are broken by the second, so each country lists its biggest city first.
SELECT name, country, population
FROM cities
ORDER BY country ASC, population DESC
LIMIT 12;

-- Step 4: OFFSET skips rows first. This is page 2 of the top-10 list.
SELECT name, country, population
FROM cities
ORDER BY population DESC
LIMIT 10 OFFSET 10;

-- Challenge: Find the 5 cities at the highest elevation_m. Show name and elevation_m, highest first.
-- Solution:
SELECT name, elevation_m FROM cities ORDER BY elevation_m DESC LIMIT 5;

-- === airports / Australia ===

-- Step 1: Sorted by state, then by name within each state.
SELECT iata, name, state
FROM airports
WHERE country = 'Australia'
ORDER BY state, name;

-- Step 2: DESC is high to low, so the ten most northerly airports. LIMIT keeps the first ten rows after sorting.
SELECT iata, name, latitude
FROM airports
WHERE country = 'Australia'
ORDER BY latitude DESC
LIMIT 10;

-- Step 3: ASC (the default) is low to high: the ten most southerly. Southern hemisphere latitudes are negative.
SELECT iata, name, latitude
FROM airports
WHERE country = 'Australia'
ORDER BY latitude ASC
LIMIT 10;

-- Step 4: OFFSET skips rows first: this is the next ten.
SELECT iata, name, latitude
FROM airports
WHERE country = 'Australia'
ORDER BY latitude DESC
LIMIT 10 OFFSET 10;

-- Challenge: Find the 5 most northerly airports in Australia. Show iata, name and latitude, northernmost first.
-- Solution:
SELECT iata, name, latitude FROM airports WHERE country = 'Australia' ORDER BY latitude DESC LIMIT 5;

-- === airports / USA ===

-- Step 1: Sorted by state, then by name within each state.
SELECT iata, name, state
FROM airports
WHERE country = 'USA'
ORDER BY state, name;

-- Step 2: DESC is high to low, so the ten most northerly airports. LIMIT keeps the first ten rows after sorting.
SELECT iata, name, latitude
FROM airports
WHERE country = 'USA'
ORDER BY latitude DESC
LIMIT 10;

-- Step 3: ASC (the default) is low to high: the ten most southerly. Southern hemisphere latitudes are negative.
SELECT iata, name, latitude
FROM airports
WHERE country = 'USA'
ORDER BY latitude ASC
LIMIT 10;

-- Step 4: OFFSET skips rows first: this is the next ten.
SELECT iata, name, latitude
FROM airports
WHERE country = 'USA'
ORDER BY latitude DESC
LIMIT 10 OFFSET 10;

-- Challenge: Find the 5 most southerly airports in the USA. Show iata, name and latitude, southernmost first.
-- Solution:
SELECT iata, name, latitude FROM airports WHERE country = 'USA' ORDER BY latitude ASC LIMIT 5;

-- === airports / UK ===

-- Step 1: Sorted by state, then by name within each state.
SELECT iata, name, state
FROM airports
WHERE country = 'UK'
ORDER BY state, name;

-- Step 2: DESC is high to low, so the ten most northerly airports. LIMIT keeps the first ten rows after sorting.
SELECT iata, name, latitude
FROM airports
WHERE country = 'UK'
ORDER BY latitude DESC
LIMIT 10;

-- Step 3: ASC (the default) is low to high: the ten most southerly. Southern hemisphere latitudes are negative.
SELECT iata, name, latitude
FROM airports
WHERE country = 'UK'
ORDER BY latitude ASC
LIMIT 10;

-- Step 4: OFFSET skips rows first: this is the next ten.
SELECT iata, name, latitude
FROM airports
WHERE country = 'UK'
ORDER BY latitude DESC
LIMIT 10 OFFSET 10;

-- Challenge: Find the 5 most southerly airports in the UK. Show iata, name and latitude, southernmost first.
-- Solution:
SELECT iata, name, latitude FROM airports WHERE country = 'UK' ORDER BY latitude ASC LIMIT 5;
