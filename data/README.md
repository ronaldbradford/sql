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
| `cities.csv` | 34,298 | World cities with more than 15,000 people (and national capitals): name, country code (`iso2`, so it joins to `countries.csv`), region code, population, elevation, time zone and coordinates | [GeoNames](https://www.geonames.org/export/) (cities15000 extract), CC BY 4.0 |
| `gapminder.csv` | 682 | Population, life expectancy and fertility for 62 countries, every five years from 1955 to 2005 | Gapminder Foundation, via [vega-datasets](https://github.com/vega/vega-datasets) |

These are snapshots taken in December 2026. They are copies of the original data, so check the original source and licence before you reuse them in your own work.

## Sources and licences

Every file was taken from the source named here, trimmed to the columns the course uses and otherwise loaded unchanged. The licence stays with the data, so if you reuse a file, follow the terms listed for it. This is a summary and not legal advice. Check the original source before you rely on it.

| File | Source | Licence | Notes |
| --- | --- | --- | --- |
| `weather.csv` | [Open-Meteo Historical Weather API](https://open-meteo.com/en/docs/historical-weather-api) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) | Reanalysis data for a grid point near Maroochydore, not a weather station. Attribution: "Weather data by Open-Meteo.com". The free API is for non-commercial use; the data itself is licensed CC BY 4.0. |
| `penguins.csv` | [Palmer Station Antarctica LTER (Gorman, Williams and Fraser, 2014, PLoS ONE 9(3): e90081)](https://doi.org/10.1371/journal.pone.0090081) | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) | Collected by Dr Kristen Gorman at Palmer Station, part of the US Long Term Ecological Research Network. Prepared as palmerpenguins by Allison Horst and Alison Hill (github.com/allisonhorst/palmerpenguins), and copied here from vega-datasets. |
| `movies.csv` | [vega-datasets](https://github.com/vega/vega-datasets) | None stated | vega-datasets lists no original source or licence for this file, so check before you reuse it outside this course. The vega-datasets package itself is BSD 3-Clause. |
| `mpaa_ratings.csv` | [Written for this course](https://github.com/ronaldbradford/sql) | Created for this course | Six short descriptions of the MPAA film ratings. |
| `airports.csv` | [US Federal Aviation Administration airport data, via vega-datasets](https://github.com/vega/vega-datasets) | [US Government Works](https://www.usa.gov/government-works) | USA rows. |
|  | [OurAirports](https://ourairports.com/data/) | [Public domain](https://ourairports.com/data/) | Australia and UK rows (airports with an IATA code). OurAirports gives no guarantee of accuracy or fitness for use. Credit is welcome but not required. |
| `routes.csv` | [US Bureau of Transportation Statistics (2008 flights), via vega-datasets](https://www.transtats.bts.gov/) | [US Government Works](https://www.usa.gov/government-works) | Counts of flights between US airport pairs. |
| `countries.csv` | [ISO 3166-1 codes with UN M49 regions, compiled by Luke Duncalfe](https://github.com/lukes/ISO-3166-Countries-with-Regional-Codes) | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) | Built from the Wikipedia ISO 3166-1 article and the UN M49 standard. Share-alike: adapted versions must use the same licence. |
|  | [mledoze/countries (capital, area, coordinates)](https://github.com/mledoze/countries) | [ODbL 1.0](https://opendatacommons.org/licenses/odbl/1.0/) | Open Database Licence: attribute, share alike, keep open. Flags are not covered by it. |
| `cities.csv` | [GeoNames gazetteer, cities15000 extract](https://www.geonames.org/export/) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) | Credit GeoNames with a link. Provided "as is", with no warranty of accuracy, timeliness or completeness. Licence stated in download.geonames.org/export/dump/readme.txt. |
| `gapminder.csv` | [Gapminder Foundation (life expectancy, population, fertility), via vega-datasets](https://www.gapminder.org/data/) | [CC BY 4.0](https://www.gapminder.org/free-material/) | Attribute Gapminder. Licence as recorded in the vega-datasets package metadata. |

### Attribution

- Weather data by [Open-Meteo.com](https://open-meteo.com/), licensed CC BY 4.0.
- City data from [GeoNames](https://www.geonames.org/), licensed CC BY 4.0.
- Airport data for Australia and the UK from [OurAirports](https://ourairports.com/), public domain.
- Life expectancy, population and fertility data from the [Gapminder Foundation](https://www.gapminder.org/), licensed CC BY 4.0.
- Penguin measurements from the [Palmer Station LTER](https://pallter.marine.rutgers.edu/), released as CC0 1.0.
- Country codes and regions compiled by [Luke Duncalfe](https://github.com/lukes/ISO-3166-Countries-with-Regional-Codes), licensed CC BY-SA 4.0. Capital, area and coordinates from [mledoze/countries](https://github.com/mledoze/countries), licensed ODbL 1.0.
- Several files were packaged by [vega-datasets](https://github.com/vega/vega-datasets), which is licensed BSD 3-Clause. That licence covers the package, and each dataset keeps its own licence.

### Things to know before you reuse a file

- `countries.csv` combines a CC BY-SA 4.0 source with an ODbL 1.0 source. Both are share-alike licences, so keep the attribution and apply the same terms if you share a modified version.
- `movies.csv` has no source or licence recorded in vega-datasets. Treat its terms as unknown and check before reuse outside this course.
- `weather.csv` comes from the Open-Meteo free API, which is offered for non-commercial use. The data is licensed CC BY 4.0, but read [Open-Meteo's terms](https://open-meteo.com/en/terms) if you want to fetch more of it yourself.
- OurAirports and GeoNames data comes with no guarantee of accuracy or fitness for use.

## Notes

- `airports.csv` has 24 fewer US rows than the original vega-datasets file. Those rows were local airport codes that clash with real IATA codes in Australia and the UK, and none of them are used in `routes.csv`.
- In `countries.csv` the `iso2` code for Namibia is the text `NA`. Some tools wrongly read it as a missing value, so import it as text.
- In `cities.csv`, `feature_code` PPLC marks a national capital, and `elevation_m` is the GeoNames digital elevation model value. `admin1_code` is the GeoNames region code, which is the state abbreviation for the USA and a number for most other countries.
- Whole-number columns are loaded as `INTEGER`. Dates are stored as text such as `2025-12-31`.
