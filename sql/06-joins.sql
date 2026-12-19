-- JOINs (joins)
-- Combine tables on a shared key. Explore INNER, LEFT, RIGHT, FULL and CROSS with Venn diagrams.

-- === airports ===

-- Step 1: On its own, routes only has airport codes. Not very friendly.
SELECT origin, destination, flights
FROM routes
ORDER BY flights DESC
LIMIT 5;

-- Step 2: JOIN ... ON links each route to the airport whose iata equals its origin. "r" and "a" are table aliases.
SELECT r.origin, a.city, r.destination, r.flights
FROM routes r
JOIN airports a ON a.iata = r.origin
ORDER BY r.flights DESC
LIMIT 5;

-- Step 3: Join the same table twice under different aliases to name both ends of a route.
SELECT o.city AS from_city, d.city AS to_city, r.flights
FROM routes r
JOIN airports o ON o.iata = r.origin
JOIN airports d ON d.iata = r.destination
ORDER BY r.flights DESC
LIMIT 10;

-- Step 4: LEFT JOIN keeps every airport, with NULLs where no route matched. Filtering for NULL finds airports with no flights (an "anti join").
SELECT a.iata, a.name, a.state
FROM airports a
LEFT JOIN routes r ON r.origin = a.iata
WHERE r.origin IS NULL
  AND a.state = 'CA'
LIMIT 10;

-- Step 5: Joining on names is fragile. 10 of the 62 Gapminder countries (United States, Iran, Turkey and others) have no match because ISO uses different official names. This is why databases join on codes like iso3 instead.
SELECT g.country, c.iso3
FROM (SELECT DISTINCT country FROM gapminder) g
LEFT JOIN countries c ON c.name = g.country
WHERE c.iso3 IS NULL;

-- Step 6: The cities table stores only a two-letter country code. Joining to Country codes on iso2 turns it into the country name. A code is a better join key than a name, which can be spelled differently in each table.
SELECT ci.name AS city, co.name AS country, ci.population
FROM cities ci
JOIN countries co ON co.iso2 = ci.country
ORDER BY ci.population DESC
LIMIT 10;

-- Challenge: Find the 5 origin cities with the most departing flights in total. Show city, state and total_flights (the sum of flights).
-- Solution:
SELECT a.city, a.state, SUM(r.flights) AS total_flights FROM routes r JOIN airports a ON a.iata = r.origin GROUP BY a.iata, a.city, a.state ORDER BY total_flights DESC LIMIT 5;
