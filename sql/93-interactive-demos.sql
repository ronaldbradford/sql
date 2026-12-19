-- Interactive demos from the lessons
-- These are the "Try it" examples. The Join explorer, the Playground query builder and the Spreadsheet-to-table view generate their SQL from your choices, so they are not listed here.

-- === The comma join (JOINs lesson) ===

-- 1. Comma only: With nothing linking the tables, every film is paired with every rating. 3,201 films times 6 ratings is 19,206 rows. Notice the same title repeating.
SELECT m.title, r.rating
FROM movies m, mpaa_ratings r
LIMIT 8;

-- 2. Count the damage: The row count is the two table sizes multiplied. On big tables a forgotten condition can return billions of rows.
SELECT (SELECT COUNT(*) FROM movies) AS movies,
       (SELECT COUNT(*) FROM mpaa_ratings) AS ratings,
       (SELECT COUNT(*) FROM movies m, mpaa_ratings r) AS comma_rows;

-- 3. Comma + WHERE: Adding the matching condition to WHERE keeps only the pairs that belong together. That is exactly what an INNER JOIN does.
SELECT m.title, m.mpaa_rating, r.meaning
FROM movies m, mpaa_ratings r
WHERE r.rating = m.mpaa_rating
LIMIT 8;

-- 4. Same as INNER JOIN: The comma with WHERE and the INNER JOIN both give 2,594 rows. The LEFT JOIN gives 3,201, because it keeps the 607 films with no rating. The comma style cannot do that.
SELECT (SELECT COUNT(*) FROM movies m, mpaa_ratings r
        WHERE r.rating = m.mpaa_rating) AS comma_where,
       (SELECT COUNT(*) FROM movies m
        JOIN mpaa_ratings r ON r.rating = m.mpaa_rating) AS inner_join,
       (SELECT COUNT(*) FROM movies m
        LEFT JOIN mpaa_ratings r ON r.rating = m.mpaa_rating) AS left_join;

-- === VLOOKUP and XLOOKUP (JOINs lesson) ===

-- VLOOKUP-style: one match each: Each film has one rating and each rating appears once in the lookup table, so a lookup and a LEFT JOIN give the same answer.
SELECT m.title, m.mpaa_rating, r.meaning
FROM movies m
LEFT JOIN mpaa_ratings r ON r.rating = m.mpaa_rating
LIMIT 8;

-- No match: #N/A or NULL: Where nothing matches, the spreadsheet shows #N/A and SQL shows NULL. Wrap either in IFNA() or COALESCE() to show a friendlier default.
SELECT m.title, m.mpaa_rating, r.meaning
FROM movies m
LEFT JOIN mpaa_ratings r ON r.rating = m.mpaa_rating
WHERE r.meaning IS NULL
LIMIT 6;

-- Lookup: first match only: Ask a spreadsheet lookup for SFO in the routes sheet and it returns the first matching row and stops.
SELECT destination, flights
FROM routes
WHERE origin = 'SFO'
LIMIT 1;

-- JOIN: every match: A JOIN returns a row for every match. Same question, 74 answers instead of 1. This is the biggest difference.
SELECT o.iata, r.destination, r.flights
FROM airports o
JOIN routes r ON r.origin = o.iata
WHERE o.iata = 'SFO'
ORDER BY r.flights DESC;

-- === Operators (WHERE lesson) ===

-- Strings: =: Strings compare with =, and the value goes in single quotes.
SELECT species, island
FROM penguins
WHERE species = 'Gentoo';

-- Strings: <>: <> means not equal. Most databases also accept !=, but <> is the standard spelling.
SELECT DISTINCT species
FROM penguins
WHERE species <> 'Adelie';

-- Numbers: > and  >= < <=. Number values are not quoted.
SELECT species, body_mass_g
FROM penguins
WHERE body_mass_g > 5000
  AND body_mass_g < 5500;

-- Strings: alphabetical: Strings can use  too. They compare alphabetically, so Chinstrap and Gentoo both come at or after Chinstrap, and Adelie does not. This is rarely what you want, except for dates stored as text.
SELECT DISTINCT species
FROM penguins
WHERE species >= 'Chinstrap';

-- IN: IN tests a value against a list. It is shorthand for island = 'Biscoe' OR island = 'Dream', and it works for strings and numbers alike.
SELECT species, island
FROM penguins
WHERE island IN ('Biscoe', 'Dream');

-- NOT IN: NOT IN keeps everything that is not in the list. Only Torgersen is left.
SELECT DISTINCT island
FROM penguins
WHERE island NOT IN ('Biscoe', 'Dream');

-- BETWEEN: BETWEEN includes both ends, and the low value comes first.
SELECT species, body_mass_g
FROM penguins
WHERE body_mass_g BETWEEN 4000 AND 4500;

-- AND before OR: AND binds tighter than OR, like multiplication before addition. Without brackets you get every Adelie. With brackets you get only the Adelie or Gentoo penguins on Dream. When in doubt, add brackets. (Each comparison is 1 when true, so SUM counts the matching rows.)
SELECT SUM(species = 'Adelie' OR species = 'Gentoo' AND island = 'Dream') AS no_brackets,
       SUM((species = 'Adelie' OR species = 'Gentoo') AND island = 'Dream') AS with_brackets
FROM penguins;

-- IS NULL: NULL needs its own test. sex = NULL never matches anything.
SELECT species, island, sex
FROM penguins
WHERE sex IS NULL;

-- === Wildcards and LIKE (WHERE lesson) ===

-- Starts with: % stands for any run of characters, including none. 'Star%' means the title starts with Star.
SELECT title
FROM movies
WHERE title LIKE 'Star%';

-- Contains: A % on both sides finds the word anywhere in the title.
SELECT title
FROM movies
WHERE title LIKE '%War%';

-- Ends with: A % at the start only means the value ends with Jedi.
SELECT title
FROM movies
WHERE title LIKE '%Jedi';

-- _ is one character: _ stands for exactly one character. 'A_' is an A followed by any single letter, so it finds every two-letter code that starts with A.
SELECT name, iso2
FROM countries
WHERE iso2 LIKE 'A_';

-- _ and % together: 'Ep. _:' needs exactly one character before the colon, so episodes with a one-letter numeral (I and V) match, but II, III, IV and VI do not.
SELECT title
FROM movies
WHERE title LIKE 'Star Wars Ep. _:%';

-- NOT LIKE: NOT LIKE keeps the rows that do not match the pattern.
SELECT name
FROM countries
WHERE region = 'Oceania'
  AND name NOT LIKE '%Island%';

-- = is not LIKE: With =, the % is just a percent sign and the whole value must match exactly, so nothing is found. Wildcards only work with LIKE.
SELECT title
FROM movies
WHERE title = 'Star%';

-- Dates as text: Dates here are stored as text such as 2024-12-25, so a pattern finds December 2024. In databases with a real DATE type use a range or a date function instead.
SELECT date, temp_max
FROM weather
WHERE date LIKE '2024-12-%';

-- Upper and lower case: SQLite treats LIKE as case-insensitive for English letters, and so do MySQL and SQL Server by default. PostgreSQL and Oracle are case-sensitive: PostgreSQL has ILIKE for the insensitive version. 1 means true.
SELECT 'Gentoo' LIKE 'gentoo' AS sqlite_result;

-- Matching a real %: In a pattern, % is a wildcard, so '50% off' also matches '500 off' (last column, 1 means true). To match a real % or _, put an escape character in front of it and name it with ESCAPE. Then only the real '50% off' matches.
SELECT '50% off' LIKE '50\% off' ESCAPE '\' AS escaped_real,
       '500 off' LIKE '50\% off' ESCAPE '\' AS escaped_other,
       '500 off' LIKE '50% off' AS unescaped_other;

-- === Numbers and text data types (SELECT and FROM lesson) ===

-- 42 versus '42': Same digits, different types. Without quotes 42 is a number. With single quotes '42' is text. (typeof() is SQLite-specific.)
SELECT 42 AS a_number,
       '42' AS a_string,
       typeof(42) AS type_of_number,
       typeof('42') AS type_of_string;

-- Maths versus joining: The + operator adds numbers. For text you join with || (CONCAT in MySQL), so '5' and '3' become '53'.
SELECT 5 + 3 AS number_add,
       '5' || '3' AS text_join;

-- Sorting: 10 versus 9: Numbers compare by value, so 10 is not less than 9 (0 means false). Text compares character by character, so '10' comes before '9' because '1' sorts before '9' (1 means true). A number stored as text sorts the wrong way.
SELECT 10 < 9 AS numbers_10_less_than_9,
       '10' < '9' AS text_10_less_than_9;

-- Quotes in a WHERE: Text value, quoted: 'Gentoo'. Number value, bare: 6000. Column names are never quoted.
SELECT species, body_mass_g
FROM penguins
WHERE species = 'Gentoo'
  AND body_mass_g > 6000;

-- Forgetting the quotes: Without quotes, Gentoo looks like a column name, so the database looks for a column called Gentoo and reports an error. The fix is to add single quotes.
SELECT species, body_mass_g
FROM penguins
WHERE species = Gentoo;

-- An apostrophe inside text: To put a single quote inside text, double it: ''. That is the standard way in every database.
SELECT 'It''s a penguin' AS sentence;

-- === Glossary examples ===

-- CTE
WITH big AS (SELECT * FROM penguins WHERE body_mass_g > 5000)
SELECT COUNT(*) FROM big;

-- SELECT
SELECT species, island
FROM penguins;

-- WHERE
SELECT * FROM penguins
WHERE island = 'Dream';

-- GROUP BY
SELECT species, COUNT(*)
FROM penguins
GROUP BY species;

-- DISTINCT
SELECT DISTINCT species
FROM penguins;

-- Alias (AS)
SELECT body_mass_g / 1000.0 AS kg
FROM penguins;

-- LIKE and wildcards
SELECT title FROM movies
WHERE title LIKE 'Star%';

-- Scalar function
SELECT DISTINCT UPPER(genre), LENGTH(genre)
FROM movies;

-- Aggregate function
SELECT AVG(body_mass_g)
FROM penguins;

-- Comma join (implicit join)
SELECT m.title, r.meaning
FROM movies m, mpaa_ratings r
WHERE r.rating = m.mpaa_rating
LIMIT 5;

-- String (text) types
SELECT species
FROM penguins
WHERE island = 'Dream'
LIMIT 3;

-- Numeric types
SELECT species, body_mass_g
FROM penguins
WHERE body_mass_g > 6000;

-- Meta data / INFORMATION_SCHEMA
SELECT name AS column_name, type AS data_type
FROM pragma_table_info('penguins');

-- NULL
SELECT COUNT(*) FROM penguins
WHERE sex IS NULL;
