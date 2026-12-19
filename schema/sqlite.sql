-- SQLite schema for the course datasets

CREATE TABLE weather (
  date TEXT,
  temp_max REAL,
  temp_min REAL,
  rain_mm REAL,
  wind_max_kmh REAL,
  sunshine_hours REAL,
  conditions TEXT
);

CREATE TABLE penguins (
  species TEXT,
  island TEXT,
  beak_length_mm REAL,
  beak_depth_mm REAL,
  flipper_length_mm INTEGER,
  body_mass_g INTEGER,
  sex TEXT
);

CREATE TABLE movies (
  title TEXT,
  release_date TEXT,
  mpaa_rating TEXT,
  genre TEXT,
  director TEXT,
  distributor TEXT,
  running_time_min INTEGER,
  production_budget INTEGER,
  us_gross INTEGER,
  worldwide_gross INTEGER,
  rotten_tomatoes_rating INTEGER,
  imdb_rating REAL,
  imdb_votes INTEGER
);

CREATE TABLE mpaa_ratings (
  rating TEXT PRIMARY KEY,
  meaning TEXT
);

CREATE TABLE airports (
  iata TEXT PRIMARY KEY,
  name TEXT,
  city TEXT,
  state TEXT,
  country TEXT,
  latitude REAL,
  longitude REAL
);

CREATE TABLE routes (
  origin TEXT,
  destination TEXT,
  flights INTEGER
);

CREATE TABLE countries (
  name TEXT,
  iso2 TEXT PRIMARY KEY,
  iso3 TEXT,
  iso_numeric TEXT,
  region TEXT,
  sub_region TEXT,
  intermediate_region TEXT,
  capital TEXT,
  area_km2 REAL,
  latitude REAL,
  longitude REAL
);

CREATE TABLE cities (
  geonameid INTEGER PRIMARY KEY,
  name TEXT,
  country TEXT,
  admin1_code TEXT,
  feature_code TEXT,
  population INTEGER,
  elevation_m INTEGER,
  timezone TEXT,
  latitude REAL,
  longitude REAL
);

CREATE TABLE gapminder (
  country TEXT,
  year INTEGER,
  cluster INTEGER,
  pop INTEGER,
  life_expect REAL,
  fertility REAL
);
