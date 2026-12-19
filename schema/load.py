#!/usr/bin/env python
"""Build a SQLite database from the CSV files in ../data.

Usage:  python schema/load.py [database_file]

The default database file is sql.db in the current folder. Empty CSV cells
become NULL, exactly as they do in the interactive course.
"""
import csv
import os
import sqlite3
import sys

here = os.path.dirname(os.path.abspath(__file__))
data_dir = os.path.join(here, '..', 'data')
db_file = sys.argv[1] if len(sys.argv) > 1 else 'sql.db'

if os.path.exists(db_file):
    os.remove(db_file)

con = sqlite3.connect(db_file)
with open(os.path.join(here, 'sqlite.sql'), encoding='utf-8') as f:
    con.executescript(f.read())

for (table,) in con.execute("SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name").fetchall():
    types = [row[2] for row in con.execute('PRAGMA table_info(' + table + ')')]
    with open(os.path.join(data_dir, table + '.csv'), newline='', encoding='utf-8') as f:
        reader = csv.reader(f)
        next(reader)
        rows = []
        for r in reader:
            if len(r) < len(types):
                continue
            values = []
            for v, t in zip(r, types):
                if v == '':
                    values.append(None)
                elif t == 'TEXT':
                    values.append(v)
                elif t == 'INTEGER':
                    values.append(int(float(v)))
                else:
                    values.append(float(v))
            rows.append(values)
    con.executemany('INSERT INTO ' + table + ' VALUES (' + ','.join('?' * len(types)) + ')', rows)
    print(table.ljust(14), len(rows), 'rows')

con.commit()
con.close()
print('Created', db_file)
