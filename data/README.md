# Datasets

Nine tables used by the SQL course. Each one is a CSV file with a header row. Empty cells are missing values (NULL).

| File | Rows | What it is | Source and licence |
| --- | ---: | --- | --- |
| `weather.csv` | 1,826 | Daily weather for the Sunshine Coast, Queensland, 2021-01-01 to 2025-12-31 (modelled grid point near Maroochydore) | [Open-Meteo Historical Weather API](https://open-meteo.com/en/docs/historical-weather-api), CC BY 4.0 |
| `penguins.csv` | 344 | Palmer penguins: species, island and body measurements | Palmer Station LTER (Gorman, Williams and Fraser), via [vega-datasets](https://github.com/vega/vega-datasets) |
| `movies.csv` | 3,201 | Films with budgets, box office, genre, director and ratings | [vega-datasets](https://github.com/vega/vega-datasets) |
| `mpaa_ratings.csv` | 6 | Lookup table explaining each MPAA film rating | Hand-written |
| `airports.csv` | 4,052 | Airports in Australia, the USA and the UK | USA: [vega-datasets](https://github.com/vega/vega-datasets). Australia and UK: [OurAirports](https://ourairports.com/data/), public domain, airports that have an IATA code only |
| `routes.csv` | 5,366 | Flights between pairs of US airports | [vega-datasets](https://github.com/vega/vega-datasets) (flights-airport) |
| `countries.csv` | 249 | Country codes (ISO 3166-1) with UN M49 regions, capital, area and coordinates | ISO 3166-1 and UN M49 compiled by Luke Duncalfe, CC BY-SA 4.0. Capital, area and coordinates from [mledoze/countries](https://github.com/mledoze/countries), ODbL |
| `cities.csv` | 34,298 | World cities with more than 15,000 people: name, country code (`iso2`, so it joins to `countries.csv`), region code, population, elevation, time zone and coordinates | [GeoNames](https://www.geonames.org/export/) (cities15000 extract), CC BY 4.0 |
| `gapminder.csv` | 682 | Population, life expectancy and fertility for 62 countries, every five years from 1955 to 2005 | Gapminder Foundation, via [vega-datasets](https://github.com/vega/vega-datasets) |

These are snapshots taken in December 2026. They are copies of the original data, so check the original source and licence before you reuse them in your own work.

## Notes

- `airports.csv` has 24 fewer US rows than the original vega-datasets file. Those rows were local airport codes that clash with real IATA codes in Australia and the UK, and none of them are used in `routes.csv`.
- In `countries.csv` the `iso2` code for Namibia is the text `NA`. Some tools wrongly read it as a missing value, so import it as text.
- In `cities.csv`, `feature_code` PPLC marks a national capital, and `elevation_m` is the GeoNames digital elevation model value. `admin1_code` is the GeoNames region code, which is the state abbreviation for the USA and a number for most other countries.
- Whole-number columns are loaded as `INTEGER`. Dates are stored as text such as `2025-12-31`.
