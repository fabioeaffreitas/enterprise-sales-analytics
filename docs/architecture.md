# Solution Architecture

## 1. Architecture Overview

Enterprise Sales Analytics implements a layered analytical architecture using SQL Server and Power BI Desktop.

The solution separates transactional data, analytical transformations, semantic modelling, business calculations and data visualisation.

## 2. Logical Data Flow

```text
Source Layer
    AdventureWorks2025
            |
            v
SQL Analytics Layer
    analytics schema
    Four analytical views
            |
            v
Data Integration Layer
    Power Query
    Import Mode
            |
            v
Semantic Model
    FactSales
    Four dimensions
            |
            v
Business Logic Layer
    Eight DAX measures
            |
            v
Presentation Layer
    Executive Overview
```

## 3. Source Layer

The source system is the Microsoft AdventureWorks2025 sample database hosted on a local SQL Server instance.

The primary source tables are:

| Source Table | Purpose |
|---|---|
| Sales.SalesOrderHeader | Order-level transactional information |
| Sales.SalesOrderDetail | Sales order line information |
| Sales.Customer | Customer master data |
| Sales.Store | Store information |
| Person.Person | Individual customer information |
| Production.Product | Product master data |
| Production.ProductSubcategory | Product subcategories |
| Production.ProductCategory | Product categories |
| Sales.SalesTerritory | Geographical sales territories |

The original transactional tables remain unchanged.

## 4. SQL Analytics Layer

A dedicated schema named `analytics` provides a logical separation between transactional and analytical objects.

| SQL View | Purpose | Rows |
|---|---|---:|
| analytics.vw_FactSales | Sales order line transactions | 121,317 |
| analytics.vw_DimProduct | Product attributes and classifications | 504 |
| analytics.vw_DimCustomer | Customer attributes | 19,820 |
| analytics.vw_DimTerritory | Geographical attributes | 10 |

The analytical views provide a reusable interface between the relational source and the Power BI semantic model.

### Transformation Rules

- Order and shipment dates are converted to the DATE data type.
- Sales amounts are derived from LineTotal and converted to DECIMAL(19,6).
- Missing product colours and sizes are represented as Unknown.
- Missing product categories and subcategories are represented as Unclassified.
- Customers are classified as Store or Individual.
- Customer names are derived from store or individual customer information, with Unknown as the fallback value.

## 5. Data Integration Layer

Power Query imports the four analytical views into Power BI Desktop.

The imported tables are renamed to FactSales, DimProduct, DimCustomer and DimTerritory.

Data types are reviewed before loading the tables into the semantic model.

The solution uses Import Mode. Source changes are reflected in the semantic model following a successful data refresh.

## 6. Semantic Model

The semantic model follows a star schema design.

![Star Schema](../images/02_Star_Schema.png)

### Fact Table

FactSales contains 121,317 sales order lines.

Grain: one row per sales order detail record.

### Dimension Tables

- DimProduct
- DimCustomer
- DimTerritory
- DimDate

DimDate is generated using DAX and provides calendar attributes for reporting and time intelligence.

### Relationships

| Dimension Key | Fact Key | Cardinality | Filter Direction |
|---|---|---|---|
| DimProduct[ProductID] | FactSales[ProductID] | 1:* | Single |
| DimCustomer[CustomerID] | FactSales[CustomerID] | 1:* | Single |
| DimTerritory[TerritoryID] | FactSales[TerritoryID] | 1:* | Single |
| DimDate[Date] | FactSales[OrderDate] | 1:* | Single |

All four relationships are active.

Filters propagate from the dimension tables to the fact table.

ShipDate is retained as a fact attribute but does not have a separate active relationship with DimDate.

## 7. Business Logic Layer

Eight DAX measures implement reusable business calculations.

| Measure | Purpose |
|---|---|
| Total Sales | Total sales line amount |
| Total Orders | Distinct sales orders |
| Units Sold | Total quantity sold |
| Total Customers | Distinct purchasing customers |
| Average Order Value | Sales divided by distinct orders |
| Products Sold | Distinct products with sales |
| Sales PY | Prior-year sales |
| Sales YoY % | Year-over-year sales variation |

The measures respond dynamically to the semantic model filter context.

## 8. Presentation Layer

The Executive Overview dashboard provides:

- Six executive KPI cards.
- Annual sales analysis.
- Monthly sales trends.
- Sales by product category.
- Sales by geographical territory.
- Interactive year, category and territory slicers.

![Executive Overview](../images/01_Executive_Overview.png)

## 9. Architectural Design Decisions

| Decision | Rationale |
|---|---|
| Dedicated SQL analytics schema | Logical separation of analytical and transactional objects |
| SQL views | Reusable analytical interface without duplicating source tables |
| Star schema | Clear dimensional structure and predictable filtering |
| Sales order line grain | Detailed analysis across products, customers, dates and territories |
| Import Mode | Local analytical processing within Power BI |
| Single-direction relationships | Predictable filter propagation |
| Dedicated date dimension | Consistent calendar reporting and time intelligence |
| Explicit DAX measures | Centralised and reusable business calculations |
| SQL reconciliation | Independent verification of analytical results |

## 10. Data Quality and Validation

The architecture was validated through:

- Source data profiling.
- Analytical row count reconciliation.
- Referential integrity checks.
- SQL and DAX KPI reconciliation.
- Annual and monthly sales validation.
- Category and territory aggregation checks.
- Six filter context test cases.
- Thirty-six successful filter context KPI comparisons.
- Successful local Power BI refresh.

Additional details are available in the [Validation Report](validation-report.md).

## 11. Current Architecture Boundaries

This implementation is a local analytical portfolio project.

The current solution does not implement:

- Cloud data storage.
- Microsoft Fabric.
- Azure Data Factory.
- Automated orchestration.
- Incremental refresh.
- Production monitoring.
- Row-level security.
- CI/CD deployment.

These capabilities represent potential future architectural extensions rather than implemented features.

Full deployment in a separate environment has not yet been tested.

## 12. Related Documentation

- [Data Dictionary](data-dictionary.md)
- [Validation Report](validation-report.md)
- [Deployment Guide](deployment-guide.md)
- [Project Overview](../README.md)