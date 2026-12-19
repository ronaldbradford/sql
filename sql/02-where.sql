-- WHERE (where)
-- Keep only the rows that match a condition, like a spreadsheet filter.

-- === weather ===

-- Step 1: Text values go in single quotes. Column names never do.
SELECT date, temp_max, rain_mm
FROM weather
WHERE conditions = 'rain';

-- Step 2: Numbers need no quotes. Operators: = <>  >=.
SELECT date, temp_max
FROM weather
WHERE temp_max > 32;

-- Step 3: IN tests against a list. BETWEEN is inclusive at both ends. AND needs both sides true.
SELECT date, conditions, temp_max, rain_mm
FROM weather
WHERE conditions IN ('rain', 'overcast')
  AND temp_max BETWEEN 20 AND 25;

-- Step 4: Dates are stored as text like 2024-12-25, which sorts in date order, so two comparisons give you December 2024. The end date is exclusive.
SELECT date, temp_max, rain_mm
FROM weather
WHERE date >= '2024-12-01'
  AND date < '2025-01-01';

-- Challenge: Find days in 2025 that were hot (temp_max of 30 or more) and dry (rain_mm of 0). Show date and temp_max.
-- Solution:
SELECT date, temp_max FROM weather WHERE date >= '2025-01-01' AND temp_max >= 30 AND rain_mm = 0;

-- === penguins ===

-- Step 1: Text values go in single quotes. Column names never do.
SELECT species, island, body_mass_g
FROM penguins
WHERE species = 'Gentoo';

-- Step 2: Numbers need no quotes. Operators: = <>  >=.
SELECT species, island, body_mass_g
FROM penguins
WHERE body_mass_g > 5000;

-- Step 3: IN tests against a list. BETWEEN is inclusive at both ends. AND needs both sides true.
SELECT species, island, body_mass_g
FROM penguins
WHERE island IN ('Biscoe', 'Dream')
  AND body_mass_g BETWEEN 4000 AND 4500;

-- Step 4: NULL means "no value". Test it with IS NULL or IS NOT NULL. Writing = NULL never matches anything.
SELECT species, island, sex
FROM penguins
WHERE sex IS NULL;

-- Challenge: Find Gentoo penguins heavier than 5,500 g. Show species, island and body_mass_g.
-- Solution:
SELECT species, island, body_mass_g FROM penguins WHERE species = 'Gentoo' AND body_mass_g > 5500;

-- === movies ===

-- Step 1: Text equality.
SELECT title, genre, imdb_rating
FROM movies
WHERE genre = 'Comedy';

-- Step 2: Numeric comparison. Rows where the rating is NULL never match.
SELECT title, imdb_rating
FROM movies
WHERE imdb_rating >= 8;

-- Step 3: IN with a list, and BETWEEN on dates stored as text.
SELECT title, genre, release_date
FROM movies
WHERE genre IN ('Comedy', 'Drama')
  AND release_date BETWEEN '2000-01-01' AND '2004-12-31';

-- Step 4: NULL means "no value". Test it with IS NULL or IS NOT NULL. Writing = NULL never matches.
SELECT title, release_date
FROM movies
WHERE director IS NULL;

-- Step 5: OR keeps a row when either condition is true. For several values of one column, IN ('G', 'PG') says the same thing more shortly.
SELECT title, mpaa_rating, imdb_rating
FROM movies
WHERE mpaa_rating = 'G'
   OR mpaa_rating = 'PG';

-- Challenge: Find movies with an imdb_rating of 8.5 or higher and more than 100,000 imdb_votes. Show title and imdb_rating.
-- Solution:
SELECT title, imdb_rating FROM movies WHERE imdb_rating >= 8.5 AND imdb_votes > 100000;

-- === gapminder ===

-- Step 1: One country, every survey year.
SELECT country, year, life_expect
FROM gapminder
WHERE country = 'Australia';

-- Step 2: Only the country-years with life expectancy above 80.
SELECT country, year, life_expect
FROM gapminder
WHERE life_expect > 80;

-- Step 3: A list with IN plus a range with BETWEEN.
SELECT country, year, life_expect
FROM gapminder
WHERE country IN ('Australia', 'New Zealand', 'Japan')
  AND year BETWEEN 1990 AND 2005;

-- Step 4: AND needs both conditions. These are the countries where life expectancy was still below 60 in 2005.
SELECT country, year, life_expect
FROM gapminder
WHERE year = 2005
  AND life_expect < 60;

-- Challenge: Which countries had a fertility rate below 1.5 in 2005? Show country and fertility.
-- Solution:
SELECT country, fertility FROM gapminder WHERE year = 2005 AND fertility < 1.5;

-- === countries ===

-- Step 1: Text goes in single quotes.
SELECT name, iso2, area_km2
FROM countries
WHERE region = 'Oceania';

-- Step 2: Numbers need no quotes. These are the territories larger than five million square kilometres. The chart shows each one's area.
SELECT name, iso2, area_km2
FROM countries
WHERE area_km2 > 5000000;

-- Step 3: IN tests against a list; AND needs both conditions. These are the tiny places.
SELECT name, region, area_km2
FROM countries
WHERE region IN ('Europe', 'Oceania')
  AND area_km2 < 1000;

-- Step 4: Namibia's code really is the text NA. Some tools wrongly read 'NA' as a missing value, which is a famous data bug. Here it is just text.
SELECT name, iso2
FROM countries
WHERE iso2 = 'NA';

-- Step 5: IS NULL finds the territories with no UN region.
SELECT name, area_km2
FROM countries
WHERE region IS NULL;

-- Challenge: Find the countries whose sub_region is Australia and New Zealand. Show name and iso3.
-- Solution:
SELECT name, iso3 FROM countries WHERE sub_region = 'Australia and New Zealand';

-- === cities ===

-- Step 1: Text goes in single quotes. Chart longitude against latitude and the 313 Australian cities draw a rough map.
SELECT name, admin1_code, population, latitude, longitude
FROM cities
WHERE country = 'AU';

-- Step 2: Numbers need no quotes. These are the cities of more than five million people.
SELECT name, country, population
FROM cities
WHERE population > 5000000;

-- Step 3: IN tests against a list. BETWEEN is inclusive at both ends. AND needs both conditions.
SELECT name, country, population
FROM cities
WHERE country IN ('AU', 'NZ')
  AND population BETWEEN 100000 AND 300000;

-- Step 4: PPLC is the GeoNames code for a national capital. Chart longitude against latitude for a map of the world capitals.
SELECT name, country, population, latitude, longitude
FROM cities
WHERE feature_code = 'PPLC';

-- Step 5: IS NULL finds the cities with no region code, such as city states.
SELECT name, country, population
FROM cities
WHERE admin1_code IS NULL;

-- Challenge: Find the cities in Japan (country = JP) with more than 1,000,000 people. Show name and population.
-- Solution:
SELECT name, population FROM cities WHERE country = 'JP' AND population > 1000000;

-- === airports / Australia ===

-- Step 1: Two conditions joined with AND: both must be true. Text goes in single quotes. Chart longitude against latitude and the airports draw a rough map.
SELECT iata, name, latitude, longitude
FROM airports
WHERE country = 'Australia'
  AND state = 'QLD';

-- Step 2: Numbers need no quotes. This finds the far south, which is Tasmania and Victoria.
SELECT iata, name, latitude, longitude
FROM airports
WHERE country = 'Australia'
  AND latitude < -38;

-- Step 3: IN tests against a list of values, so state IN ('QLD', 'NT') means either one.
SELECT iata, name, state, latitude, longitude
FROM airports
WHERE country = 'Australia'
  AND state IN ('QLD', 'NT');

-- Step 4: NULL means no value. Test for it with IS NULL (writing = NULL never matches).
SELECT iata, name, state, latitude, longitude
FROM airports
WHERE country = 'Australia'
  AND city IS NULL;

-- Challenge: Find airports in Queensland (state = QLD) whose name contains the word Island. Show iata and name.
-- Solution:
SELECT iata, name FROM airports WHERE country = 'Australia' AND state = 'QLD' AND name LIKE '%Island%';

-- === airports / USA ===

-- Step 1: Two conditions joined with AND: both must be true. Text goes in single quotes. Chart longitude against latitude and the airports draw a rough map.
SELECT iata, name, latitude, longitude
FROM airports
WHERE country = 'USA'
  AND state = 'CA';

-- Step 2: Numbers need no quotes. This finds north of 65 degrees, deep in the Arctic.
SELECT iata, name, latitude, longitude
FROM airports
WHERE country = 'USA'
  AND latitude > 65;

-- Step 3: IN tests against a list of values, so state IN ('HI', 'AK') means either one.
SELECT iata, name, state, latitude, longitude
FROM airports
WHERE country = 'USA'
  AND state IN ('HI', 'AK');

-- Step 4: Text compares with = and goes in single quotes. Capital letters matter in many databases, so write the city exactly as stored.
SELECT iata, name, state, latitude, longitude
FROM airports
WHERE country = 'USA'
  AND city = 'Houston';

-- Challenge: Find airports in Texas (state = TX) whose name contains the word Regional. Show iata and name.
-- Solution:
SELECT iata, name FROM airports WHERE country = 'USA' AND state = 'TX' AND name LIKE '%Regional%';

-- === airports / UK ===

-- Step 1: Two conditions joined with AND: both must be true. Text goes in single quotes. Chart longitude against latitude and the airports draw a rough map.
SELECT iata, name, latitude, longitude
FROM airports
WHERE country = 'UK'
  AND state = 'Scotland';

-- Step 2: Numbers need no quotes. This finds the far north of Scotland and its islands.
SELECT iata, name, latitude, longitude
FROM airports
WHERE country = 'UK'
  AND latitude > 57;

-- Step 3: IN tests against a list of values, so state IN ('Wales', 'Northern Ireland') means either one.
SELECT iata, name, state, latitude, longitude
FROM airports
WHERE country = 'UK'
  AND state IN ('Wales', 'Northern Ireland');

-- Step 4: Text compares with = and goes in single quotes. Capital letters matter in many databases, so write the city exactly as stored.
SELECT iata, name, state, latitude, longitude
FROM airports
WHERE country = 'UK'
  AND city = 'London';

-- Challenge: Find airports in England (state = England) whose name contains the word International. Show iata and name.
-- Solution:
SELECT iata, name FROM airports WHERE country = 'UK' AND state = 'England' AND name LIKE '%International%';
