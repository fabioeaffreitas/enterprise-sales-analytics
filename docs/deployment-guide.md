# Deployment and Reproducibility Guide

## 1. Purpose

This document provides instructions for reproducing the Enterprise Sales Analytics solution in a local SQL Server and Power BI Desktop environment.

The guide covers environment preparation, database configuration, SQL analytics deployment, Power BI connectivity, data refresh and technical validation.

The original implementation has passed local technical acceptance. The complete deployment procedure has not yet been independently tested in a separate clean environment.

## 2. Prerequisites

| Component | Requirement |
|---|---|
| Operating System | Windows 11 or another supported Windows environment |
| Database Engine | SQL Server compatible with AdventureWorks2025 |
| Database Management | SQL Server Management Studio |
| Sample Database | AdventureWorks2025 |
| Business Intelligence | Power BI Desktop |
| Version Control | Git, optional for local execution |
| Repository Access | GitHub or downloaded repository files |

### Database Permissions

The deployment account requires sufficient permissions to:

- Connect to the SQL Server instance.
- Access AdventureWorks2025.
- Read the required source tables.
- Create the analytics schema.
- Create or alter analytical views.
- Execute validation queries.

The account used by Power BI requires read access to the analytical views.

Administrative permissions may be required to restore the sample database. Use the minimum permissions necessary for each activity.

## 3. Obtain the Project Files

Clone or download the repository from GitHub.

The expected repository structure is:

```text
enterprise-sales-analytics/
├── README.md
├── .gitignore
├── sql/
├── powerbi/
├── images/
└── docs/
```

The repository contains SQL scripts, the Power BI report, screenshots and technical documentation.

The AdventureWorks2025 database backup must be obtained separately from Microsoft's official sample database resources.

Microsoft documentation:

https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure

## 4. Prepare the Source Database

1. Install and configure a compatible SQL Server instance.
2. Install SQL Server Management Studio.
3. Download the AdventureWorks2025 sample database backup.
4. Restore the database using SQL Server Management Studio.
5. Confirm that the restored database is named AdventureWorks2025.
6. Verify database connectivity.

Example verification query:

```sql
SELECT
    name,
    state_desc,
    compatibility_level
FROM sys.databases
WHERE name = N'AdventureWorks2025';
```

The expected database state is ONLINE.

If a different database name is used, update the SQL scripts and Power BI connection settings accordingly.

## 5. Original Development Environment

| Setting | Value |
|---|---|
| Operating System | Windows 11 |
| SQL Server Endpoint | localhost,1433 |
| Database | AdventureWorks2025 |
| Analytics Schema | analytics |
| Power BI Connectivity | Import Mode |
| Report File | EnterpriseSalesAnalytics.pbix |

The SQL Server endpoint is specific to the original local environment and must be adjusted when reproducing the solution elsewhere.

No authentication credentials are required in the repository documentation.

## 6. SQL Deployment Sequence

Open SQL Server Management Studio and connect to the target SQL Server instance.

Review each script before execution.

Execute the scripts in numerical order, following the stages described below.

### Stage 1 — Source Analysis

| Script | Purpose |
|---|---|
| 01_SourceInventory.sql | Inventory source tables and row counts |
| 02_SalesOrderHeaderProfiling.sql | Profile order-level transactions |
| 03_SalesOrderDetailProfiling.sql | Profile sales order lines |
| 04_DimensionSourceProfiling.sql | Validate dimension source counts |

These scripts establish the source data baseline before analytical objects are created.

Expected source counts:

| Source Table | Rows |
|---|---:|
| Sales.SalesOrderHeader | 31,465 |
| Sales.SalesOrderDetail | 121,317 |
| Production.Product | 504 |
| Sales.Customer | 19,820 |
| Sales.SalesTerritory | 10 |

Different sample database versions may produce different results.

### Stage 2 — Analytics Layer Deployment

| Execution Order | Script |
|---:|---|
| 5 | 05_CreateAnalyticsSchema.sql |
| 6 | 06_CreateFactSales.sql |
| 7 | 07_CreateDimProduct.sql |
| 8 | 08_CreateDimCustomerAndTerritory.sql |

These scripts create the analytical schema and four analytical views.

The view scripts use CREATE OR ALTER VIEW to support repeatable execution.

Review existing objects before running these scripts against a database containing an analytics schema.

Do not overwrite unrelated analytical objects.

### Stage 3 — Data Quality and KPI Validation

| Script | Purpose |
|---|---|
| 09_AnalyticsRowCounts.sql | Validate analytical view counts |
| 10_ReferentialIntegrity.sql | Identify missing dimension references |
| 11_KPIReconciliation.sql | Establish baseline business metrics |

Expected analytical view counts:

| View | Rows |
|---|---:|
| analytics.vw_FactSales | 121,317 |
| analytics.vw_DimProduct | 504 |
| analytics.vw_DimCustomer | 19,820 |
| analytics.vw_DimTerritory | 10 |

Expected missing dimension references:

| Dimension | Missing References |
|---|---:|
| Product | 0 |
| Customer | 0 |
| Territory | 0 |

### Stage 4 — Analytical Validation

| Script | Purpose |
|---|---|
| 12_AnnualSalesAndPriorYear.sql | Annual and prior-year sales |
| 13_AnnualYoY.sql | Year-over-year sales variation |
| 14_MonthlySales.sql | Monthly sales reconciliation |
| 15_SalesByCategory.sql | Product category aggregation |
| 16_SalesByTerritory.sql | Geographical aggregation |
| 17_FilterContextValidation.sql | Parameterised dashboard filter testing |
| 18_UnclassifiedProductValidation.sql | Product classification investigation |

Scripts 17 and 18 provide additional validation of dashboard behaviour and product dimension completeness.

Detailed expected results are available in the Validation Report.

## 7. Verify the Analytics Schema

Execute the following read-only query:

```sql
USE AdventureWorks2025;
GO

SELECT
    s.name AS SchemaName,
    USER_NAME(s.principal_id) AS SchemaOwner,
    o.name AS ObjectName,
    o.type_desc AS ObjectType
FROM sys.schemas AS s
LEFT JOIN sys.objects AS o
    ON s.schema_id = o.schema_id
WHERE s.name = N'analytics'
ORDER BY o.name;
```

The following four views should exist:

- analytics.vw_DimCustomer
- analytics.vw_DimProduct
- analytics.vw_DimTerritory
- analytics.vw_FactSales

The original environment uses dbo as the schema owner.

## 8. Configure Power BI Desktop

Open the following report:

```text
powerbi/EnterpriseSalesAnalytics.pbix
```

### 8.1 Update the Data Source

In Power BI Desktop:

1. Select Home.
2. Select Transform data.
3. Open Data source settings.
4. Select the SQL Server data source.
5. Select Change Source, if available.
6. Enter the target SQL Server endpoint.
7. Enter the AdventureWorks2025 database name.
8. Confirm the changes.
9. Configure authentication using the appropriate local credentials.

If Change Source is unavailable, inspect and update the Source step of the affected queries in Power Query.

Verify that all four imported analytical queries reference the intended SQL Server instance and database.

### 8.2 Configure Authentication

Use the authentication method supported by the target SQL Server environment.

Credentials must be configured locally through Power BI Desktop.

Do not store passwords, access tokens or connection secrets in SQL scripts, documentation or version-controlled files.

### 8.3 Refresh the Semantic Model

1. Apply any Power Query changes.
2. Select Close & Apply.
3. Return to the report view.
4. Select Refresh.
5. Wait for the refresh operation to complete.
6. Confirm that no connection or data transformation errors are reported.

The solution uses Import Mode. The imported semantic model is updated following a successful refresh.

## 9. Verify the Semantic Model

Open Model View and confirm the presence of five tables:

- FactSales
- DimProduct
- DimCustomer
- DimTerritory
- DimDate

Verify the following relationships:

| Dimension Key | Fact Key | Cardinality | Direction |
|---|---|---|---|
| DimProduct[ProductID] | FactSales[ProductID] | 1:* | Single |
| DimCustomer[CustomerID] | FactSales[CustomerID] | 1:* | Single |
| DimTerritory[TerritoryID] | FactSales[TerritoryID] | 1:* | Single |
| DimDate[Date] | FactSales[OrderDate] | 1:* | Single |

All four relationships must be active.

Confirm that DimDate remains marked as a date table.

![Expected Star Schema](../images/02_Star_Schema.png)

## 10. Verify the Executive Dashboard

Open the Executive Overview report page.

Clear all year, category and territory slicer selections.

Confirm the following baseline KPI values:

| KPI | Expected Value |
|---|---:|
| Total Sales | 109,846,381.40 |
| Total Orders | 31,465 |
| Units Sold | 274,914 |
| Total Customers | 19,119 |
| Average Order Value | 3,491.07 |
| Products Sold | 266 |

![Expected Executive Overview](../images/01_Executive_Overview.png)

The expected results apply to the AdventureWorks2025 dataset used in the original implementation.

## 11. Execute Filter Context Tests

Use 17_FilterContextValidation.sql to generate independent SQL reference results.

Configure the Year, Category and Territory parameters according to each test case.

A NULL parameter represents an unrestricted filter.

| Test Case | Year | Category | Territory | Expected Sales |
|---|---|---|---|---:|
| TC01 | All | All | All | 109,846,381.40 |
| TC02 | 2024 | All | All | 43,671,889.50 |
| TC03 | All | Bikes | All | 94,651,172.70 |
| TC04 | All | All | Canada | 16,355,770.45 |
| TC05 | 2024 | Bikes | All | 36,313,572.48 |
| TC06 | 2024 | Bikes | Canada | 4,924,929.56 |

For each test case:

1. Configure the SQL validation parameters.
2. Execute the SQL reference query.
3. Apply the corresponding Power BI slicer selections.
4. Compare all six dashboard KPIs.
5. Inspect the dashboard chart responses.
6. Record any discrepancies.

The complete expected KPI results are available in the Validation Report.

Restore all slicers to their unrestricted state after testing.

## 12. Troubleshooting

| Issue | Recommended Action |
|---|---|
| SQL Server connection failure | Verify the instance name, network configuration and authentication |
| Database not found | Confirm that AdventureWorks2025 has been restored |
| Analytics schema not found | Review and execute the schema creation script |
| Analytical views not found | Review the execution of scripts 06–08 |
| SQL permission errors | Verify the permissions required for the relevant activity |
| Power BI authentication failure | Review local data source credentials |
| Certificate or encryption error | Verify SQL Server certificate configuration and trusted connection settings |
| Power Query refresh failure | Inspect source connections and transformation steps |
| Unexpected row counts | Verify the sample database version and source data |
| KPI discrepancies | Review SQL view definitions, DAX measures and active filters |
| Incorrect date ordering | Verify the DimDate sorting configuration |
| Unexpected filter behaviour | Review active relationships and visual interactions |

Investigate the root cause before changing the analytical model or business calculations.

Do not disable connection security controls merely to bypass an authentication or certificate error.

## 13. Security and Repository Hygiene

Before publishing or distributing the project:

- Review SQL scripts for embedded credentials.
- Review Power BI data source information.
- Confirm that imported data originates from the intended sample database.
- Exclude database backup files and local database files.
- Exclude temporary files and local configuration files containing secrets.
- Review screenshots for sensitive information.
- Avoid including personal or production data.

The PBIX file contains imported analytical data and connection metadata. Review its contents before public distribution.

## 14. Deployment Acceptance Criteria

A reproduced environment should satisfy the following criteria:

- AdventureWorks2025 is available.
- The analytics schema exists.
- All four analytical views are available.
- Analytical row counts match the reference dataset.
- Missing dimension references equal zero.
- Power BI connects to the intended SQL Server instance.
- Data refresh completes successfully.
- Five semantic model tables are present.
- Four active one-to-many relationships are configured.
- All six baseline KPIs match the SQL reference results.
- All six filter context test cases pass.
- All 36 filter context KPI comparisons match.
- Dashboard baseline is restored.
- The Power BI report is saved successfully.

## 15. Deployment Scope and Limitations

This guide describes a local SQL Server and Power BI Desktop deployment.

The current project does not include:

- Automated infrastructure provisioning.
- Cloud deployment.
- Power BI Service publication.
- On-premises data gateway configuration.
- Scheduled refresh.
- CI/CD pipelines.
- Production security configuration.
- Automated regression testing.

The original implementation passed local technical acceptance on 30 December 2026.

The full deployment sequence has not yet been independently executed in a separate clean environment. Successful reproduction should therefore be confirmed using the acceptance criteria defined in this guide.

## 16. Related Documentation

- [Project Overview](../README.md)
- [Solution Architecture](architecture.md)
- [Data Dictionary](data-dictionary.md)
- [Validation Report](validation-report.md)