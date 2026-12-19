-- DDL, DML, DQL, DCL, TCL examples
-- GRANT and REVOKE are shown for illustration: SQLite has no users or permissions, so they do not run there. Run this file on a copy of the database, because it creates and changes tables.

-- === DQL: Data Query Language ===
-- Reads data without changing it.

-- Read some rows
SELECT species, COUNT(*) AS n
FROM penguins
GROUP BY species;

-- === DML: Data Manipulation Language ===
-- Adds, changes and removes rows.

-- Make a scratch table
DROP TABLE IF EXISTS my_pets;
CREATE TABLE my_pets (id INTEGER PRIMARY KEY, name TEXT NOT NULL, kind TEXT, weight_kg REAL);
SELECT * FROM my_pets;

-- INSERT rows
INSERT INTO my_pets (name, kind, weight_kg) VALUES
  ('Pip', 'penguin', 4.2),
  ('Rex', 'dog', 18.5),
  ('Mog', 'cat', 4.0);
SELECT * FROM my_pets;

-- UPDATE rows
UPDATE my_pets
SET weight_kg = weight_kg + 0.5
WHERE kind = 'penguin';
SELECT * FROM my_pets;

-- DELETE rows
DELETE FROM my_pets
WHERE name = 'Mog';
SELECT * FROM my_pets;

-- Forgot WHERE?
-- Without WHERE, DELETE removes every row. Try it, then ROLLBACK in the TCL tab.
DELETE FROM my_pets;
SELECT COUNT(*) AS rows_left FROM my_pets;

-- === DDL: Data Definition Language ===
-- Creates and changes the structure: tables, columns, indexes, views.

-- CREATE TABLE
CREATE TABLE IF NOT EXISTS my_pets (id INTEGER PRIMARY KEY, name TEXT NOT NULL, kind TEXT, weight_kg REAL);
SELECT name, type FROM pragma_table_info('my_pets');

-- ALTER TABLE: add a column
ALTER TABLE my_pets ADD COLUMN adopted_on TEXT;
SELECT name, type FROM pragma_table_info('my_pets');

-- CREATE INDEX
CREATE INDEX IF NOT EXISTS idx_pets_kind ON my_pets (kind);
SELECT name, tbl_name FROM sqlite_master WHERE type = 'index' AND tbl_name = 'my_pets';

-- CREATE VIEW
CREATE VIEW IF NOT EXISTS heavy_pets AS
  SELECT name, weight_kg FROM my_pets WHERE weight_kg > 10;
SELECT * FROM heavy_pets;

-- CREATE TABLE AS SELECT
DROP TABLE IF EXISTS big_penguins;
CREATE TABLE big_penguins AS
  SELECT species, island, body_mass_g FROM penguins WHERE body_mass_g > 6000;
SELECT * FROM big_penguins;

-- DROP TABLE
DROP VIEW IF EXISTS heavy_pets;
DROP TABLE IF EXISTS my_pets;
SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name;

-- === DCL: Data Control Language ===
-- Decides who is allowed to do what.

-- Give a role read access
-- Not runnable in SQLite (no users or roles)
GRANT SELECT ON penguins TO analyst;
GRANT INSERT, UPDATE ON my_pets TO app_user;

-- Take access away
-- Not runnable in SQLite
REVOKE UPDATE ON my_pets FROM app_user;

-- === TCL: Transaction Control Language ===
-- Groups changes so they all succeed or all fail.

-- Set up a table
DROP TABLE IF EXISTS my_pets;
CREATE TABLE my_pets (id INTEGER PRIMARY KEY, name TEXT, kind TEXT);
INSERT INTO my_pets (name, kind) VALUES ('Pip','penguin'), ('Rex','dog');
SELECT * FROM my_pets;

-- ROLLBACK undoes a mistake
BEGIN;
DELETE FROM my_pets;
SELECT COUNT(*) AS inside_transaction FROM my_pets;
ROLLBACK;
SELECT COUNT(*) AS after_rollback FROM my_pets;

-- COMMIT keeps the changes
BEGIN;
INSERT INTO my_pets (name, kind) VALUES ('Mog','cat');
COMMIT;
SELECT * FROM my_pets;
