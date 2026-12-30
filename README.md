# Enterprise Sales Analytics

An end-to-end sales analytics project using SQL Server, AdventureWorks2025, Power BI and DAX, demonstrating dimensional modelling, data quality, business intelligence and analytical validation.

## Project Overview

This project transforms a relational transactional database into a structured analytical solution through a dedicated SQL analytics layer, a dimensional data model and an interactive executive dashboard.

The project demonstrates the application of database engineering expertise to modern data engineering and business intelligence workflows.

## Executive Dashboard

![Executive Overview](images/01_Executive_Overview.png)

## Key Business Metrics

| KPI | Value |
|---|---:|
| Total Sales | 109,846,381.40 |
| Total Orders | 31,465 |
| Units Sold | 274,914 |
| Total Customers | 19,119 |
| Average Order Value | 3,491.07 |
| Products Sold | 266 |

## Technology Stack

- SQL Server
- SQL Server Management Studio (SSMS)
- AdventureWorks2025
- Power BI Desktop
- Power Query
- DAX
- Git and GitHub

## Solution Architecture

```text
AdventureWorks2025
        |
        v
SQL Analytics Layer
        |
        v
Power Query
        |
        v
Power BI Semantic Model
        |
        v
DAX Business Measures
        |
        v
Interactive Executive Dashboard
```

## Dimensional Data Model

The analytical model follows a star schema design with one fact table and four dimensions.

![Star Schema](images/02_Star_Schema.png)

| Table | Role | Rows |
|---|---|---:|
| FactSales | Sales order line transactions | 121,317 |
| DimProduct | Product attributes and classifications | 504 |
| DimCustomer | Customer attributes | 19,820 |
| DimTerritory | Geographical sales territories | 10 |
| DimDate | Calendar and time intelligence | — |

The fact table operates at sales order line granularity. All four relationships are active, one-to-many, with single-direction filtering from the dimensions to the fact table.

## DAX Measures

- Total Sales
- Total Orders
- Units Sold
- Total Customers
- Average Order Value
- Products Sold
- Sales PY
- Sales YoY %

## Dashboard Features

- Six executive KPI cards
- Annual sales analysis
- Monthly sales trends
- Sales by product category
- Sales by territory
- Interactive year, category and territory filters
- Cross-filtering and cross-highlighting

## Data Quality and Validation

The solution was validated against SQL Server reference queries.

| Validation Area | Result |
|---|---|
| SQL scripts | 18 reviewed or verified |
| SQL analytics views | 4 verified |
| Missing product references | 0 |
| Missing customer references | 0 |
| Missing territory references | 0 |
| DAX measures reconciled | 8 |
| Filter context test cases | 6/6 passed |
| Filter context KPI comparisons | 36/36 matched |
| Local Power BI refresh | Successful |

Validation included source profiling, referential integrity checks, KPI reconciliation, time intelligence, dimensional aggregation and combined filter context testing.

## Key Business Insights

- Bikes account for approximately 86.16% of total sales.
- Southwest is the highest-revenue sales territory.
- Annual sales increased by 38.18% in 2024 compared with 2023.
- The product dimension contains 209 unclassified products with no associated sales transactions.

## Repository Structure

```text
enterprise-sales-analytics/
├── README.md
├── .gitignore
├── sql/
├── powerbi/
├── images/
└── docs/
```

## Technical Documentation

- [Solution Architecture](docs/architecture.md)
- [Data Dictionary](docs/data-dictionary.md)
- [Validation Report](docs/validation-report.md)
- [Deployment Guide](docs/deployment-guide.md)

## Known Limitations

- The source dataset covers 30 May 2022 to 29 June 2025.
- The first and last reporting years contain partial-year data.
- Year-over-year comparisons involving partial years should be interpreted with caution.
- Unclassified products are retained in the product dimension but excluded from the dashboard category slicer.
- The monthly sales visual uses horizontal scrolling.
- The solution has been validated in a local SQL Server and Power BI Desktop environment.
- Full deployment in a separate environment has not yet been tested.

## Project Status

Local development and technical validation completed on 30 December 2026.

## Professional Development

This project is part of an ongoing professional development initiative focused on extending enterprise database administration expertise into cloud data engineering, analytics and modern data platforms.

## Data Source

Microsoft AdventureWorks2025 sample database.

This project is intended for educational and professional portfolio purposes.

## Third-Party Data and Licensing

This project uses the Microsoft AdventureWorks2025 sample database for educational and professional portfolio purposes.

The AdventureWorks sample database is distributed as part of the Microsoft SQL Server Samples repository.

- **Source:** [Microsoft SQL Server Samples](https://github.com/microsoft/sql-server-samples)
- **Third-party licence:** [MIT License](./THIRD-PARTY-LICENSE.txt)
- **Copyright:** Microsoft Corporation.

The original third-party licence and copyright notice are preserved in this repository.

This is an independent portfolio project and is not affiliated with or endorsed by Microsoft.