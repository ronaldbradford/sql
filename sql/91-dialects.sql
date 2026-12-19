-- SQL dialects: the same task in each database

-- === First 5 rows ===
-- Row limiting is the most famous difference.

-- SQLite:
SELECT * FROM penguins
LIMIT 5;

-- MySQL / VillageSQL / Percona Server / MariaDB:
SELECT * FROM penguins
LIMIT 5;

-- PostgreSQL:
SELECT * FROM penguins
LIMIT 5;
-- or: FETCH FIRST 5 ROWS ONLY

-- DuckDB:
SELECT * FROM penguins
LIMIT 5;
-- or FROM-first: FROM penguins LIMIT 5;

-- SQL Server:
SELECT TOP 5 * FROM penguins;
-- or: ORDER BY ... OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY

-- Oracle:
SELECT * FROM penguins
FETCH FIRST 5 ROWS ONLY;   -- 12c and later

-- ISO standard:
SELECT * FROM penguins
FETCH FIRST 5 ROWS ONLY;

-- === Join two strings ===
-- In MySQL the || operator means OR unless a special mode is on.

-- SQLite:
SELECT species || ' on ' || island
FROM penguins;

-- MySQL / VillageSQL / Percona Server / MariaDB:
SELECT CONCAT(species, ' on ', island)
FROM penguins;

-- PostgreSQL:
SELECT species || ' on ' || island
FROM penguins;
-- or CONCAT(...)

-- DuckDB:
SELECT species || ' on ' || island
FROM penguins;
-- or CONCAT(...)

-- SQL Server:
SELECT species + ' on ' + island
FROM penguins;
-- or CONCAT(...)

-- Oracle:
SELECT species || ' on ' || island
FROM penguins;

-- ISO standard:
SELECT species || ' on ' || island
FROM penguins;

-- === Current date and time ===
-- CURRENT_TIMESTAMP is the portable choice.

-- SQLite:
SELECT datetime('now'), date('now');
-- also CURRENT_TIMESTAMP

-- MySQL / VillageSQL / Percona Server / MariaDB:
SELECT NOW(), CURDATE();

-- PostgreSQL:
SELECT NOW(), CURRENT_DATE;

-- DuckDB:
SELECT now(), current_date;

-- SQL Server:
SELECT GETDATE(), SYSDATETIME();

-- Oracle:
SELECT SYSDATE FROM dual;
-- Oracle needs a FROM, so it supplies dual

-- ISO standard:
SELECT CURRENT_TIMESTAMP, CURRENT_DATE;

-- === Add 7 days to a date ===
-- Date arithmetic is wildly different everywhere.

-- SQLite:
SELECT date('now', '+7 days');

-- MySQL / VillageSQL / Percona Server / MariaDB:
SELECT DATE_ADD(CURDATE(), INTERVAL 7 DAY);

-- PostgreSQL:
SELECT CURRENT_DATE + INTERVAL '7 days';

-- DuckDB:
SELECT current_date + INTERVAL 7 DAY;

-- SQL Server:
SELECT DATEADD(day, 7, GETDATE());

-- Oracle:
SELECT SYSDATE + 7 FROM dual;

-- ISO standard:
SELECT CURRENT_DATE + INTERVAL '7' DAY;

-- === Auto-numbered primary key ===
-- Identity columns became standard in SQL:2003.

-- SQLite:
CREATE TABLE t (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT
);

-- MySQL / VillageSQL / Percona Server / MariaDB:
CREATE TABLE t (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100)
);

-- PostgreSQL:
CREATE TABLE t (
  id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name TEXT
);
-- older: id SERIAL

-- DuckDB:
CREATE SEQUENCE t_id_seq;
CREATE TABLE t (
  id INTEGER PRIMARY KEY DEFAULT nextval('t_id_seq'),
  name VARCHAR
);
-- no AUTOINCREMENT keyword: use a sequence

-- SQL Server:
CREATE TABLE t (
  id INT IDENTITY(1,1) PRIMARY KEY,
  name NVARCHAR(100)
);

-- Oracle:
CREATE TABLE t (
  id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name VARCHAR2(100)
);

-- ISO standard:
CREATE TABLE t (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name VARCHAR(100)
);

-- === Quote a column name with a space ===
-- Backticks and square brackets are vendor extras.

-- SQLite:
SELECT species AS "my column"
FROM penguins;

-- MySQL / VillageSQL / Percona Server / MariaDB:
SELECT species AS `my column`
FROM penguins;

-- PostgreSQL:
SELECT species AS "my column"
FROM penguins;

-- DuckDB:
SELECT species AS "my column"
FROM penguins;

-- SQL Server:
SELECT species AS [my column]
FROM penguins;

-- Oracle:
SELECT species AS "my column"
FROM penguins;

-- ISO standard:
SELECT species AS "my column"
FROM penguins;

-- === Combine values into one string ===
-- String aggregation was standardised late (LISTAGG in SQL:2016).

-- SQLite:
SELECT island, GROUP_CONCAT(DISTINCT species)
FROM penguins GROUP BY island;

-- MySQL / VillageSQL / Percona Server / MariaDB:
SELECT island, GROUP_CONCAT(DISTINCT species SEPARATOR ', ')
FROM penguins GROUP BY island;

-- PostgreSQL:
SELECT island, STRING_AGG(DISTINCT species, ', ')
FROM penguins GROUP BY island;

-- DuckDB:
SELECT island, STRING_AGG(DISTINCT species, ', ')
FROM penguins GROUP BY island;
-- or GROUP BY ALL

-- SQL Server:
SELECT island, STRING_AGG(species, ', ')
FROM penguins GROUP BY island;  -- 2017+

-- Oracle:
SELECT island,
  LISTAGG(DISTINCT species, ', ') WITHIN GROUP (ORDER BY species)
FROM penguins GROUP BY island;

-- ISO standard:
SELECT island,
  LISTAGG(DISTINCT species, ', ') WITHIN GROUP (ORDER BY species)
FROM penguins GROUP BY island;

-- === Insert or update (upsert) ===
-- MERGE is the standard way; many databases offer a shorter form.

-- SQLite:
INSERT INTO kv (k, v) VALUES ('a', 1)
ON CONFLICT (k) DO UPDATE SET v = v + 1;

-- MySQL / VillageSQL / Percona Server / MariaDB:
INSERT INTO kv (k, v) VALUES ('a', 1)
ON DUPLICATE KEY UPDATE v = v + 1;

-- PostgreSQL:
INSERT INTO kv (k, v) VALUES ('a', 1)
ON CONFLICT (k) DO UPDATE SET v = kv.v + 1;

-- DuckDB:
INSERT INTO kv (k, v) VALUES ('a', 1)
ON CONFLICT (k) DO UPDATE SET v = kv.v + 1;
-- or INSERT OR REPLACE INTO ...

-- SQL Server:
MERGE kv AS t
USING (SELECT 'a' AS k, 1 AS v) AS s ON t.k = s.k
WHEN MATCHED THEN UPDATE SET v = t.v + 1
WHEN NOT MATCHED THEN INSERT (k, v) VALUES (s.k, s.v);

-- Oracle:
MERGE INTO kv t
USING (SELECT 'a' AS k, 1 AS v FROM dual) s ON (t.k = s.k)
WHEN MATCHED THEN UPDATE SET t.v = t.v + 1
WHEN NOT MATCHED THEN INSERT (k, v) VALUES (s.k, s.v);

-- ISO standard:
MERGE INTO kv t
USING (VALUES ('a', 1)) AS s (k, v) ON t.k = s.k
WHEN MATCHED THEN UPDATE SET v = t.v + 1
WHEN NOT MATCHED THEN INSERT (k, v) VALUES (s.k, s.v);

-- === FULL OUTER JOIN ===
-- SQLite added RIGHT and FULL JOIN in version 3.39 (2022); MySQL still lacks FULL JOIN.

-- SQLite:
SELECT * FROM a FULL OUTER JOIN b ON a.id = b.id;   -- 3.39+

-- MySQL / VillageSQL / Percona Server / MariaDB:
SELECT * FROM a LEFT JOIN b ON a.id = b.id
UNION
SELECT * FROM a RIGHT JOIN b ON a.id = b.id;  -- emulated

-- PostgreSQL:
SELECT * FROM a FULL OUTER JOIN b ON a.id = b.id;

-- DuckDB:
SELECT * FROM a FULL OUTER JOIN b ON a.id = b.id;

-- SQL Server:
SELECT * FROM a FULL OUTER JOIN b ON a.id = b.id;

-- Oracle:
SELECT * FROM a FULL OUTER JOIN b ON a.id = b.id;

-- ISO standard:
SELECT * FROM a FULL OUTER JOIN b ON a.id = b.id;
