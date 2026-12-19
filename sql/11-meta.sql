-- Meta data (meta)
-- Ask the database about itself: which tables and columns exist, and what type each one has.

-- === penguins ===

-- Step 1: Every column has a data type. Here penguins has text columns (species, island, sex) and number columns (flipper_length_mm, body_mass_g). pragma_table_info is SQLite's way to list them; other databases use INFORMATION_SCHEMA.COLUMNS.
SELECT name AS column_name, type AS data_type
FROM pragma_table_info('penguins');

-- Step 2: The list of every table in this database. In MySQL, PostgreSQL and SQL Server the same question is SELECT table_name FROM information_schema.tables.
SELECT name, type
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;

-- Step 3: Meta data is queryable like any other data, so you can group and count it. This lists each table with its number of columns. Here pragma_table_info runs once for every table name.
SELECT m.name AS table_name, COUNT(*) AS columns
FROM sqlite_master m, pragma_table_info(m.name) p
WHERE m.type = 'table'
GROUP BY m.name
ORDER BY columns DESC;

-- Step 4: Which tables have a column called country? A question that is hard to answer by opening tables one by one is a single query on the meta data. These are good keys for a JOIN.
SELECT m.name AS table_name, p.name AS column_name
FROM sqlite_master m, pragma_table_info(m.name) p
WHERE m.type = 'table'
  AND p.name = 'country';

-- Step 5: Find every column whose name contains "date". SQLite stores dates as text, so the type is TEXT. Databases such as MySQL and PostgreSQL would show DATE.
SELECT m.name AS table_name, p.name AS column_name, p.type AS data_type
FROM sqlite_master m, pragma_table_info(m.name) p
WHERE m.type = 'table'
  AND p.name LIKE '%date%';

-- Challenge: How many columns does the weather table have? Use pragma_table_info and return a single number.
-- Solution:
SELECT COUNT(*) FROM pragma_table_info('weather');
