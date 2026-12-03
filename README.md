# Public Transport Operations & Performance Analysis

A MySQL portfolio project for exploring public transport operations through relational data and practical SQL analysis. It examines routes, trips, buses, drivers, passenger demand, ticket revenue, timetable records, and delays.

## Project objectives
- Identify high-demand routes and passenger movement patterns
- Compare route-level passenger volume and ticket revenue
- Examine trip schedules and journey duration
- Review bus and driver trip assignments
- Understand delay frequency, causes, and severity
- Build operational KPIs using joins, aggregations, CTEs, and window functions

## Database design

The database contains **8 related tables**:

| Table | Purpose |
|---|---|
| `routes` | Route names, source, destination, and distance |
| `buses` | Bus number, type, and capacity |
| `drivers` | Driver details and experience |
| `trips` | Route, bus, driver, and trip schedule |
| `passengers` | Passenger count, ticket revenue, boarding and dropping stops |
| `delays` | Delay duration and recorded reason |
| `stops` | Stop names and city |
| `stop_times` | Arrival and departure times for a trip at a stop |

## SQL skills demonstrated
- Filtering, sorting, DISTINCT, and NULL handling
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- `GROUP BY`, `HAVING`, INNER JOIN, and LEFT JOIN
- CASE expressions and conditional classification
- Subqueries and common table expressions (CTEs)
- Window functions: `RANK`, `DENSE_RANK`, `ROW_NUMBER`, and cumulative `SUM`
- Date/time functions and operational KPI calculations
- Basic data-quality checks

## Repository structure
```text
Transport_DB/
├── README.md
├── transport_sql_500_queries.sql       # Original practice file (preserved)
└── transport_operations_analysis.sql   # Clean setup and curated analysis queries
```

## How to run
1. Install MySQL 8.0 or later (the curated script uses CTEs and window functions).
2. Open MySQL Workbench or your MySQL client.
3. Run `transport_operations_analysis.sql`.
4. Execute the analysis queries from top to bottom, or select individual queries.

**Safety:** The curated script uses `CREATE DATABASE IF NOT EXISTS` and does not drop an existing database. If tables with the same names already exist in `Transport_DB`, use a separate empty database or back up your data before running the table-creation statements.

## Dataset and limitations

The SQL file includes sample records for demonstration and practice. The current trips are recorded on **one operating date (1 August 2026)**, and timetable stop records cover only a subset of trips. The sample is suitable for learning joins, aggregations, ranking, and operational summaries, but it is not sufficient for reliable multi-day trend analysis or real-world transport conclusions.

The sample data is illustrative; it should not be presented as official transport authority data. Passenger-to-capacity calculations are estimates based on the supplied sample values.

## Tools
- MySQL 8.0+
- MySQL Workbench (recommended client)
- GitHub

## Future improvements
- Add validated, multi-day public transport data
- Expand stop-time coverage across all trips
- Add route-level and time-period dashboards
- Validate data constraints and query outputs in MySQL
- Add an ER diagram and documented sample result screenshots

## Author
**Ajay Vasudevan**  
B.Sc. Data Science | Portfolio project
