-- SELECT and FROM (select)
-- Choose which columns to see, and which table they come from.

-- === weather ===

-- Step 1: The star means "every column". Great for a first look. This table has one row per day.
SELECT *
FROM weather;

-- Step 2: List only the columns you need, separated by commas. The order you write them is the order they appear.
SELECT date, temp_max, temp_min, rain_mm
FROM weather;

-- Step 3: DISTINCT removes duplicate rows. Nearly 1,800 days collapse to a handful of weather conditions.
SELECT DISTINCT conditions
FROM weather;

-- Step 4: You can calculate new columns. AS names the result column (an alias), like a formula column in a spreadsheet.
SELECT date, temp_max, temp_min,
       ROUND(temp_max - temp_min, 1) AS daily_range
FROM weather;

-- Challenge: Show each date and the hours of sunshine converted to minutes. Round to the nearest whole number and name it sunshine_minutes.
-- Solution:
SELECT date, ROUND(sunshine_hours * 60) AS sunshine_minutes FROM weather;

-- === penguins ===

-- Step 1: The star means "every column".
SELECT *
FROM penguins;

-- Step 2: List only the columns you need.
SELECT species, island, body_mass_g
FROM penguins;

-- Step 3: DISTINCT removes duplicate rows. 344 penguins collapse to three species.
SELECT DISTINCT species
FROM penguins;

-- Step 4: Calculated columns, named with AS.
SELECT species, body_mass_g / 1000.0 AS body_mass_kg
FROM penguins;

-- Challenge: Show every distinct combination of island and sex in penguins.
-- Solution:
SELECT DISTINCT island, sex FROM penguins;

-- === movies ===

-- Step 1: Every column of every film.
SELECT *
FROM movies;

-- Step 2: Just the columns you name.
SELECT title, genre, imdb_rating
FROM movies;

-- Step 3: Each genre once. NULL is a "genre" too: those films have none recorded.
SELECT DISTINCT genre
FROM movies;

-- Step 4: A calculated column. If either side is NULL, the result is NULL.
SELECT title, worldwide_gross - production_budget AS profit
FROM movies;

-- Challenge: Show each movie title and its running time in hours (running_time_min divided by 60.0) as hours.
-- Solution:
SELECT title, running_time_min / 60.0 AS hours FROM movies;

-- === gapminder ===

-- Step 1: Every country-year row.
SELECT *
FROM gapminder;

-- Step 2: Choose just three columns.
SELECT country, year, life_expect
FROM gapminder;

-- Step 3: The survey years, once each: every five years from 1955 to 2005.
SELECT DISTINCT year
FROM gapminder;

-- Step 4: Population in millions, as a calculated column.
SELECT country, year, pop / 1000000.0 AS pop_millions
FROM gapminder;

-- Challenge: Show each country with life expectancy converted to months (life_expect times 12) as life_months.
-- Solution:
SELECT country, life_expect * 12 AS life_months FROM gapminder;

-- === countries ===

-- Step 1: Every country and territory with all of its columns. iso2, iso3 and iso_numeric are three different ISO 3166-1 codes for the same place.
SELECT *
FROM countries;

-- Step 2: Just the names and the three code styles. The numeric code is stored as text so 036 keeps its leading zero.
SELECT name, iso2, iso3, iso_numeric
FROM countries;

-- Step 3: The UN regions, each once. Two rows (Antarctica and Taiwan) have no region, so NULL appears as its own value.
SELECT DISTINCT region
FROM countries;

-- Step 4: Join text with ||. Each row becomes a label like AUS (AU).
SELECT name, iso3 || ' (' || iso2 || ')' AS codes
FROM countries;

-- Challenge: Show each country name and its three-letter code in lower case, called code. Use LOWER(iso3).
-- Solution:
SELECT name, LOWER(iso3) AS code FROM countries;

-- === cities ===

-- Step 1: Every city with all ten columns. There are 34,298 rows, so the result shows only the first ones. feature_code PPLC marks a national capital.
SELECT *
FROM cities;

-- Step 2: Three of the ten columns. country holds the two-letter ISO code, which is also iso2 in the Country codes table.
SELECT name, country, population
FROM cities;

-- Step 3: Each country code once. 244 countries and territories have at least one city of 15,000 people.
SELECT DISTINCT country
FROM cities;

-- Step 4: The || operator joins text and AS names the result. Each row becomes a label like Brisbane, AU.
SELECT name || ', ' || country AS place, population
FROM cities;

-- Challenge: Show each city name and its population in thousands, called population_k. Use population / 1000.
-- Solution:
SELECT name, population / 1000 AS population_k FROM cities;

-- === airports / Australia ===

-- Step 1: This table holds airports from several countries, so a WHERE clause keeps just Australia (you will meet WHERE properly in lesson 2). The star means every column.
SELECT *
FROM airports
WHERE country = 'Australia';

-- Step 2: Four of the seven columns.
SELECT iata, name, city, state
FROM airports
WHERE country = 'Australia';

-- Step 3: Every state and territory value once.
SELECT DISTINCT state
FROM airports
WHERE country = 'Australia';

-- Step 4: The || operator joins text and AS names the result. Notice some places are empty (NULL): about 40 percent of these Australian airports have no city recorded, and joining text with NULL gives NULL.
SELECT iata, city || ', ' || state AS place
FROM airports
WHERE country = 'Australia';

-- Challenge: For airports in Australia, show one column called airport that joins iata, a dash and name, like BNE - Brisbane International Airport.
-- Solution:
SELECT iata || ' - ' || name AS airport FROM airports WHERE country = 'Australia';

-- === airports / USA ===

-- Step 1: This table holds airports from several countries, so a WHERE clause keeps just the USA (you will meet WHERE properly in lesson 2). The star means every column.
SELECT *
FROM airports
WHERE country = 'USA';

-- Step 2: Four of the seven columns.
SELECT iata, name, city, state
FROM airports
WHERE country = 'USA';

-- Step 3: Every state or territory value once.
SELECT DISTINCT state
FROM airports
WHERE country = 'USA';

-- Step 4: The || operator joins text and AS names the result.
SELECT iata, city || ', ' || state AS place
FROM airports
WHERE country = 'USA';

-- Challenge: For airports in the USA, show one column called airport that joins iata, a dash and name, like HNL - Honolulu International.
-- Solution:
SELECT iata || ' - ' || name AS airport FROM airports WHERE country = 'USA';

-- === airports / UK ===

-- Step 1: This table holds airports from several countries, so a WHERE clause keeps just the UK (you will meet WHERE properly in lesson 2). The star means every column.
SELECT *
FROM airports
WHERE country = 'UK';

-- Step 2: Four of the seven columns.
SELECT iata, name, city, state
FROM airports
WHERE country = 'UK';

-- Step 3: Every nation of the UK value once.
SELECT DISTINCT state
FROM airports
WHERE country = 'UK';

-- Step 4: The || operator joins text and AS names the result.
SELECT iata, city || ', ' || state AS place
FROM airports
WHERE country = 'UK';

-- Challenge: For airports in the UK, show one column called airport that joins iata, a dash and name, like LHR - London Heathrow Airport.
-- Solution:
SELECT iata || ' - ' || name AS airport FROM airports WHERE country = 'UK';
