-- CASE, COALESCE, windows (more)
-- If-then logic, fill-in-the-blank for NULLs, and calculations across neighbouring rows.

-- === penguins ===

-- Step 1: CASE checks conditions top to bottom and returns the first match, like nested IF in a spreadsheet.
SELECT title, imdb_rating,
       CASE
         WHEN imdb_rating >= 8 THEN 'Great'
         WHEN imdb_rating >= 6 THEN 'Good'
         ELSE 'Meh'
       END AS verdict
FROM movies
WHERE imdb_rating IS NOT NULL
ORDER BY imdb_rating DESC
LIMIT 10;

-- Step 2: COALESCE returns its first non-NULL argument, so empty cells show as "Unknown".
SELECT COALESCE(sex, 'Unknown') AS sex, COUNT(*) AS n
FROM penguins
GROUP BY COALESCE(sex, 'Unknown');

-- Step 3: A window function ranks within each species but keeps every row. PARTITION BY is like GROUP BY that does not collapse.
SELECT species, body_mass_g,
       RANK() OVER (PARTITION BY species ORDER BY body_mass_g DESC) AS rank_in_species
FROM penguins
WHERE body_mass_g IS NOT NULL
ORDER BY rank_in_species, species
LIMIT 12;

-- Step 4: A 7-day moving average of the maximum temperature through the 2024-25 summer: each row averages itself and the six rows before it. Try the line chart.
SELECT date, temp_max,
       ROUND(AVG(temp_max) OVER (ORDER BY date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 1) AS avg_7day
FROM weather
WHERE date >= '2024-12-01' AND date < '2025-03-01';

-- Challenge: For each year in gapminder, find the country with the highest life_expect. Return year, country, life_expect.
-- Solution:
SELECT year, country, life_expect FROM (SELECT year, country, life_expect, RANK() OVER (PARTITION BY year ORDER BY life_expect DESC) AS rk FROM gapminder) WHERE rk = 1;
