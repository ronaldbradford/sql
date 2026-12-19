# sql

Learning and using SQL.

This repository holds every dataset and every SQL statement used in the interactive course **Learn SQL with real data**, so you can run the examples on your own machine, in any SQLite-compatible tool.

## Contents

| Folder | What is in it |
| --- | --- |
| `data/` | The nine datasets as CSV files, with the source, link and licence of each one in `data/README.md` |
| `schema/` | `sqlite.sql` creates the tables, and `load.py` builds a ready-to-use database from the CSV files |
| `sql/` | All the SQL, one file per lesson |

## Quick start

You need Python 3 and, optionally, the `sqlite3` command line tool.

```
python schema/load.py sql.db
sqlite3 sql.db
```

Then run any statement from the files in `sql/`, for example:

```
sqlite3 sql.db < sql/01-select.sql
```

The examples use SQLite syntax (version 3.39 or newer). `sql/91-dialects.sql` shows how the same tasks are written in MySQL, PostgreSQL, DuckDB, SQL Server, Oracle and standard SQL.

## The SQL files

| File | Lesson |
| --- | --- |
| `01-select.sql` | SELECT and FROM, in every dataset |
| `02-where.sql` | WHERE |
| `03-orderby.sql` | ORDER BY and LIMIT |
| `04-groupby.sql` | Aggregates and GROUP BY |
| `05-having.sql` | HAVING |
| `06-joins.sql` | JOINs |
| `07-sets.sql` | UNION, INTERSECT, EXCEPT |
| `08-with.sql` | Subqueries and WITH |
| `09-more.sql` | CASE, COALESCE, windows |
| `10-functions.sql` | Scalar and aggregate functions |
| `11-meta.sql` | Meta data |
| `90-fix-the-error.sql` | Broken queries and their fixes, including queries that run but give the wrong answer |
| `91-dialects.sql` | The same task in each database |
| `92-languages-ddl-dml-dql.sql` | DDL, DML, DQL, DCL and TCL |
| `93-interactive-demos.sql` | The "Try it" demos: the comma join, VLOOKUP, operators, wildcards, data types, and the glossary examples |

Each lesson file has the explanation as a comment above each statement, and ends each dataset with its challenge and a solution. Lessons that offer several datasets (SELECT, WHERE, ORDER BY and GROUP BY) have one section per dataset, and the airports have one per country.

Some statements are not meant to run cleanly. The "Forgetting the quotes" demo in `93` fails on purpose, `GRANT` and `REVOKE` in `92` are not supported by SQLite, and everything in `90` is deliberately broken. `92` creates and changes tables, so run it on a copy of the database.

Queries that the course builds from your clicks (the Join explorer and the Playground query builder) are generated on the fly and are not listed.

## Author

Ronald Bradford. [ronaldbradford.com](https://ronaldbradford.com) · [LinkedIn](https://linkedin.com/in/ronaldbradford) · [Kanangra I/O](https://kanangra.io)

The code and SQL in this repository are examples for learning. Each dataset keeps the licence of its original source. The sources, links and licences are listed in [`data/README.md`](data/README.md#sources-and-licences).
