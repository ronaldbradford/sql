-- Fix the error: broken queries and their fixes
-- kind: error = fails, silent = runs but gives the wrong answer, portable = runs in SQLite but not in other databases

-- Case 1 [error] typo: Keywords must be spelled correctly. The error points at the first word SQLite cannot understand.
-- Broken:
SELEC species, island
FROM penguins;
-- Fixed:
SELECT species, island FROM penguins;

-- Case 2 [error] col: A column name that does not exist. The schema panel lists exact names.
-- Broken:
SELECT specie, body_mass_g
FROM penguins;
-- Fixed:
SELECT species, body_mass_g FROM penguins;

-- Case 3 [error] table: Table names must match exactly, including the plural.
-- Broken:
SELECT *
FROM penguin
LIMIT 5;
-- Fixed:
SELECT * FROM penguins LIMIT 5;

-- Case 4 [error] quotes: Without quotes, Gentoo is read as a column name. Text values need single quotes.
-- Broken:
SELECT species, island
FROM penguins
WHERE species = Gentoo;
-- Fixed:
SELECT species, island FROM penguins WHERE species = 'Gentoo';

-- Case 5 [error] in-list: IN needs its list inside parentheses, with the values separated by commas.
-- Broken:
SELECT species, island
FROM penguins
WHERE island IN 'Dream', 'Biscoe';
-- Fixed:
SELECT species, island FROM penguins WHERE island IN ('Dream', 'Biscoe');

-- Case 6 [error] like-quotes: A LIKE pattern is text, so it needs single quotes. The wildcard % goes inside them.
-- Broken:
SELECT title
FROM movies
WHERE title LIKE Star%;
-- Fixed:
SELECT title FROM movies WHERE title LIKE 'Star%';

-- Case 7 [silent] or-text: Each side of OR must be a full condition. 'Biscoe' alone is not a test, so only the Dream penguins came back. Repeat the column (island = 'Biscoe') or use IN ('Dream', 'Biscoe').
-- Broken:
SELECT species, island
FROM penguins
WHERE island = 'Dream' OR 'Biscoe';
-- Fixed:
SELECT species, island FROM penguins WHERE island = 'Dream' OR island = 'Biscoe';

-- Case 8 [silent] eq-wild: = compares the whole value exactly, so % is just a percent sign and nothing matches. Wildcards only work with LIKE.
-- Broken:
SELECT title
FROM movies
WHERE title = 'Star%';
-- Fixed:
SELECT title FROM movies WHERE title LIKE 'Star%';

-- Case 9 [silent] star-wild: The SQL wildcard for any run of characters is %, not *. The star only means "every column" in SELECT *.
-- Broken:
SELECT title
FROM movies
WHERE title LIKE 'Star*';
-- Fixed:
SELECT title FROM movies WHERE title LIKE 'Star%';

-- Case 10 [silent] between-order: BETWEEN needs the low value first, then the high value. Reversed, no number can be in the range, so you get zero rows and no error.
-- Broken:
SELECT species, body_mass_g
FROM penguins
WHERE body_mass_g BETWEEN 5000 AND 4000;
-- Fixed:
SELECT species, body_mass_g FROM penguins WHERE body_mass_g BETWEEN 4000 AND 5000;

-- Case 11 [silent] and-or: AND is evaluated before OR, so the broken query returns every Adelie, on any island. Put the OR part in parentheses to group it first.
-- Broken:
SELECT species, island
FROM penguins
WHERE species = 'Adelie' OR species = 'Gentoo' AND island = 'Dream';
-- Goal: Adelie or Gentoo penguins that live on Dream;
-- Fixed:
SELECT species, island FROM penguins WHERE (species = 'Adelie' OR species = 'Gentoo') AND island = 'Dream';

-- Case 12 [portable] double-eq: SQL uses a single = to compare. SQLite tolerates ==, but MySQL, PostgreSQL, SQL Server and Oracle reject it.
-- Broken:
SELECT species, island
FROM penguins
WHERE species == 'Gentoo';
-- Fixed:
SELECT species, island FROM penguins WHERE species = 'Gentoo';

-- Case 13 [error] comma: A trailing comma promises another column. Remove it.
-- Broken:
SELECT species, island,
FROM penguins;
-- Fixed:
SELECT species, island FROM penguins;

-- Case 14 [error] agg-where: WHERE cannot see aggregates because groups do not exist yet. Use HAVING.
-- Broken:
SELECT species, COUNT(*) AS n
FROM penguins
WHERE COUNT(*) > 100
GROUP BY species;
-- Fixed:
SELECT species, COUNT(*) AS n FROM penguins GROUP BY species HAVING COUNT(*) > 100;

-- Case 15 [error] order: Clause order is fixed: SELECT, FROM, WHERE, GROUP BY, HAVING, ORDER BY, LIMIT. A condition on a group belongs in HAVING.
-- Broken:
SELECT species, COUNT(*) AS n
FROM penguins
GROUP BY species
WHERE n > 100;
-- Fixed:
SELECT species, COUNT(*) AS n FROM penguins GROUP BY species HAVING n > 100;

-- Case 16 [error] ambiguous: Both airport aliases have a city column. Qualify it with o. or d.
-- Broken:
SELECT city, r.flights
FROM routes r
JOIN airports o ON o.iata = r.origin
JOIN airports d ON d.iata = r.destination
LIMIT 5;
-- Fixed:
SELECT o.city, r.flights FROM routes r JOIN airports o ON o.iata = r.origin JOIN airports d ON d.iata = r.destination LIMIT 5;

-- Case 17 [error] union: Both sides of a UNION need the same number of columns.
-- Broken:
SELECT origin, destination FROM routes
UNION
SELECT iata FROM airports;
-- Fixed:
SELECT origin, destination FROM routes UNION SELECT iata, name FROM airports;

-- Case 18 [error] alias: You can only ORDER BY an alias that you actually defined with AS.
-- Broken:
SELECT species, AVG(body_mass_g)
FROM penguins
GROUP BY species
ORDER BY avg_mass;
-- Fixed:
SELECT species, AVG(body_mass_g) AS avg_mass FROM penguins GROUP BY species ORDER BY avg_mass;

-- Case 19 [silent] null: No error, no rows. NULL is "unknown", and = NULL is never true. Use IS NULL. The correct answer has 10 rows.
-- Broken:
SELECT species, island
FROM penguins
WHERE sex = NULL;
-- Fixed:
SELECT species, island FROM penguins WHERE sex IS NULL;

-- Case 20 [portable] dq: SQLite forgives double-quoted text. PostgreSQL, SQL Server and Oracle treat "Steven Spielberg" as a column name and fail. Always use single quotes for values.
-- Broken:
SELECT title
FROM movies
WHERE director = "Steven Spielberg";
-- Fixed:
SELECT title FROM movies WHERE director = 'Steven Spielberg';

-- Case 21 [portable] bare: SQLite picks an arbitrary island for each species. Other databases refuse. Every selected column must be grouped or aggregated.
-- Broken:
SELECT species, island, COUNT(*) AS n
FROM penguins
GROUP BY species;
-- Fixed:
SELECT species, island, COUNT(*) AS n FROM penguins GROUP BY species, island;
