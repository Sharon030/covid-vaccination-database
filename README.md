# COVID-19 Vaccination Relational Database

A relational database of global COVID-19 vaccination data, designed and built in SQLite.

## What it does

- Models vaccination data in an ER diagram and normalises it into **9 linked tables** with primary and foreign keys
- Loads **390,000+ rows** from 9 CSV files covering countries, US states, vaccine manufacturers and age groups
- Uses SQL queries with joins and subqueries to compare vaccination trends by country, vaccine type and week

## Tech

SQL · SQLite · Relational data modelling (ER diagram, normalisation)

## Database design

| Table | Purpose |
| --- | --- |
| `Source` | Data sources and their websites |
| `Country` | Countries, ISO codes and data source |
| `Vaccine` | Vaccine names |
| `AgeGroup` | Age group labels |
| `US_State` | US states |
| `CountryVaccination` | Daily vaccination figures per country |
| `ManufacturerVaccination` | Vaccinations per country by vaccine manufacturer |
| `VaccinationAgeGroup` | Vaccination rates per country by age group |
| `StateVaccinations` | Daily vaccination figures per US state |

The full ER model is in [`docs/er-model.pdf`](docs/er-model.pdf).

## Repository layout

```
sql/schema.sql     CREATE TABLE statements
sql/queries.sql    Analysis queries
data/              Source CSV files
docs/              ER model, query results and screenshots
```

## How to run

1. Install [SQLite](https://www.sqlite.org/download.html) or [DB Browser for SQLite](https://sqlitebrowser.org/).
2. Create a new database and run `sql/schema.sql` to create the tables.
3. Import each CSV in `data/` into its matching table.
4. Run the queries in `sql/queries.sql`.

## Example queries

- **Query D.1:** daily vaccinations per country and vaccine type up to 2021, split into year, month and day
- **Query D.2:** weekly people fully vaccinated in China, Chile, the US, New Zealand, Sweden and Sri Lanka across 2021–2022

---

Built as a database assignment for the Master of Information Technology at RMIT University (2026).
