# Data Dictionary

## 1. Introduction

This document describes the analytical data model implemented in the Enterprise Sales Analytics project.

It defines the model tables, column semantics, business measures, relationships, transformation rules and analytical limitations.

## 2. Model Overview

| Table | Type | Primary Model Key | Rows |
|---|---|---|---:|
| FactSales | Fact | SalesOrderDetailID | 121,317 |
| DimProduct | Dimension | ProductID | 504 |
| DimCustomer | Dimension | CustomerID | 19,820 |
| DimTerritory | Dimension | TerritoryID | 10 |
| DimDate | Dimension | Date | 1,461 expected |

DimDate covers the complete calendar years from 2022 to 2025. Its expected row count is derived from the calendar definition.

## 3. FactSales

**Source:** analytics.vw_FactSales

**Grain:** One row per sales order detail record.

**Source tables:** Sales.SalesOrderHeader and Sales.SalesOrderDetail.

| Column | Logical Data Type | Description |
|---|---|---|
| SalesOrderDetailID | Integer | Unique sales order line identifier |
| SalesOrderID | Integer | Sales order identifier |
| OrderDate | Date | Date on which the order was placed |
| ShipDate | Date | Date on which the order was shipped |
| CustomerID | Integer | Customer dimension reference |
| TerritoryID | Integer | Territory dimension reference |
| ProductID | Integer | Product dimension reference |
| OnlineOrderFlag | Boolean | Indicates whether the order was placed online |
| OrderQty | Integer | Quantity ordered for the sales line |
| UnitPrice | Decimal | Unit selling price |
| UnitPriceDiscount | Decimal | Unit price discount expressed as a fraction |
| SalesAmount | Decimal | Sales line amount after applicable unit price discount |

### Transformation Rules

- OrderDate and ShipDate are converted to SQL DATE.
- SalesAmount is derived from the source LineTotal and converted to DECIMAL(19,6).
- SalesOrderHeader and SalesOrderDetail are joined using SalesOrderID.
- SalesAmount excludes order-level tax and freight.

### Aggregation Behaviour

| Column | Aggregation |
|---|---|
| SalesAmount | SUM |
| OrderQty | SUM |
| SalesOrderID | DISTINCTCOUNT |
| CustomerID | DISTINCTCOUNT |
| ProductID | DISTINCTCOUNT |
| UnitPrice | Non-additive |
| UnitPriceDiscount | Non-additive |

Identifiers must not be summed.

Distinct order, customer and product counts are not necessarily additive across reporting groups.

## 4. DimProduct

**Source:** analytics.vw_DimProduct

**Grain:** One row per product.

| Column | Logical Data Type | Description |
|---|---|---|
| ProductID | Integer | Unique product identifier |
| ProductName | Text | Product descriptive name |
| ProductNumber | Text | Business product reference |
| Color | Text | Product colour |
| ProductSize | Text | Product size |
| StandardCost | Decimal | Product standard cost |
| ListPrice | Decimal | Product list price |
| Subcategory | Text | Product subcategory |
| Category | Text | Product category |

### Transformation Rules

- Missing colours are replaced with Unknown.
- Missing sizes are replaced with Unknown.
- Missing subcategories and categories are replaced with Unclassified.
- LEFT JOIN operations preserve products without classifications.

### Product Classification Profile

| Category | Total Products | Products With Sales | Products Without Sales |
|---|---:|---:|---:|
| Bikes | 97 | 97 | 0 |
| Components | 134 | 111 | 23 |
| Clothing | 35 | 34 | 1 |
| Accessories | 29 | 24 | 5 |
| Unclassified | 209 | 0 | 209 |
| Total | 504 | 266 | 238 |

Unclassified products are retained in the dimension to preserve source completeness.

The Unclassified category is excluded only from the dashboard category slicer because it has no associated sales transactions.

## 5. DimCustomer

**Source:** analytics.vw_DimCustomer

**Grain:** One row per customer.

| Column | Logical Data Type | Description |
|---|---|---|
| CustomerID | Integer | Unique customer identifier |
| AccountNumber | Text | Customer account reference |
| CustomerType | Text | Store or Individual classification |
| CustomerName | Text | Store or individual customer name |

### Transformation Rules

- Customers with a StoreID are classified as Store.
- Other customers are classified as Individual.
- Store name is preferred when available.
- Individual customer names are constructed using FirstName and LastName.
- TRIM removes leading and trailing spaces from individual names.
- Empty individual names are converted to NULL.
- Unknown is used when no valid customer name is available.

The dimension contains 19,820 customers, of which 19,119 have associated sales transactions.

## 6. DimTerritory

**Source:** analytics.vw_DimTerritory

**Grain:** One row per sales territory.

| Column | Logical Data Type | Description |
|---|---|---|
| TerritoryID | Integer | Unique territory identifier |
| TerritoryName | Text | Sales territory name |
| CountryRegionCode | Text | Country or region code |
| TerritoryGroup | Text | Geographical territory group |

### Territory Reference Data

| TerritoryID | TerritoryName | CountryRegionCode | TerritoryGroup |
|---:|---|---|---|
| 1 | Northwest | US | North America |
| 2 | Northeast | US | North America |
| 3 | Central | US | North America |
| 4 | Southwest | US | North America |
| 5 | Southeast | US | North America |
| 6 | Canada | CA | North America |
| 7 | France | FR | Europe |
| 8 | Germany | DE | Europe |
| 9 | Australia | AU | Pacific |
| 10 | United Kingdom | GB | Europe |

## 7. DimDate

**Source:** DAX calculated table.

**Grain:** One row per calendar date.

**Calendar coverage:** 1 January 2022 to 31 December 2025.

| Column | Logical Data Type | Description |
|---|---|---|
| Date | Date | Unique calendar date |
| Year | Integer | Calendar year |
| Quarter | Text | Calendar quarter label |
| MonthNumber | Integer | Calendar month number |
| MonthName | Text | Full month name |
| MonthShort | Text | Abbreviated month name |
| YearMonth | Text | Year and month reporting label |
| YearMonthSort | Integer | Chronological year-month sorting key |
| DayOfMonth | Integer | Day within the calendar month |
| DayOfWeek | Integer | Numerical weekday sorting key |
| DayName | Text | Weekday name |
| IsWeekend | Boolean | Weekend indicator |

### Date Table Configuration

DimDate is marked as a date table using the Date column.

| Display Column | Sort Column |
|---|---|
| MonthName | MonthNumber |
| MonthShort | MonthNumber |
| DayName | DayOfWeek |
| YearMonth | YearMonthSort |

The calendar covers complete years, while the actual transactional dataset covers 30 May 2022 to 29 June 2025.

## 8. Model Relationships

| Dimension Key | Fact Key | Cardinality | Direction | Status |
|---|---|---|---|---|
| DimProduct[ProductID] | FactSales[ProductID] | 1:* | Single | Active |
| DimCustomer[CustomerID] | FactSales[CustomerID] | 1:* | Single | Active |
| DimTerritory[TerritoryID] | FactSales[TerritoryID] | 1:* | Single | Active |
| DimDate[Date] | FactSales[OrderDate] | 1:* | Single | Active |

All relationships propagate filters from the dimension to the fact table.

![Star Schema](../images/02_Star_Schema.png)

## 9. DAX Measure Dictionary

All eight measures are stored in FactSales.

### 9.1 Total Sales

```dax
Total Sales =
SUM(FactSales[SalesAmount])
```

**Business definition:** Total sales line amount within the current filter context, excluding order-level tax and freight.

**Display format:** Decimal, two decimal places.

**Validated baseline:** 109,846,381.40.

### 9.2 Total Orders

```dax
Total Orders =
DISTINCTCOUNT(FactSales[SalesOrderID])
```

**Business definition:** Number of distinct sales orders.

**Display format:** Whole number.

**Validated baseline:** 31,465.

### 9.3 Units Sold

```dax
Units Sold =
SUM(FactSales[OrderQty])
```

**Business definition:** Total quantity of products sold.

**Display format:** Whole number.

**Validated baseline:** 274,914.

### 9.4 Total Customers

```dax
Total Customers =
DISTINCTCOUNT(FactSales[CustomerID])
```

**Business definition:** Number of distinct customers with sales transactions in the current filter context.

**Display format:** Whole number.

**Validated baseline:** 19,119.

### 9.5 Average Order Value

```dax
Average Order Value =
DIVIDE([Total Sales], [Total Orders])
```

**Business definition:** Total sales divided by the number of distinct orders in the current filter context.

**Display format:** Decimal, two decimal places.

**Validated baseline:** 3,491.07.

DIVIDE provides safe handling of zero denominators.

### 9.6 Products Sold

```dax
Products Sold =
DISTINCTCOUNT(FactSales[ProductID])
```

**Business definition:** Number of distinct products with sales transactions.

**Display format:** Whole number.

**Validated baseline:** 266.

### 9.7 Sales PY

```dax
Sales PY =
CALCULATE(
    [Total Sales],
    SAMEPERIODLASTYEAR(DimDate[Date])
)
```

**Business definition:** Sales for the corresponding period in the previous calendar year.

**Dependency:** Total Sales and DimDate.

### 9.8 Sales YoY %

```dax
Sales YoY % =
DIVIDE(
    [Total Sales] - [Sales PY],
    [Sales PY]
)
```

**Business definition:** Percentage variation between current-period sales and prior-year sales.

**Display format:** Percentage, two decimal places.

**Dependencies:** Total Sales and Sales PY.

### Time Intelligence Validation

| Year | Total Sales | Sales PY | Sales YoY % |
|---|---:|---:|---:|
| 2022 | 14,561,051.59 | Blank | Blank |
| 2023 | 31,604,921.95 | 14,561,051.59 | 117.05% |
| 2024 | 43,671,889.50 | 31,604,921.95 | 38.18% |
| 2025 | 20,008,518.36 | 43,671,889.50 | -54.18% |

Only the 2024 versus 2023 annual comparison represents two complete reporting years.

## 10. Data Quality Rules

| Rule | Expected Result | Validation Status |
|---|---|---|
| FactSales row count | 121,317 | Passed |
| Missing product references | 0 | Passed |
| Missing customer references | 0 | Passed |
| Missing territory references | 0 | Passed |
| Unclassified products with sales | 0 | Passed |
| DAX measure reconciliation | 8 measures | Passed |
| Filter context test cases | 6 of 6 | Passed |
| Filter context KPI comparisons | 36 of 36 | Passed |

## 11. Analytical Considerations

- SalesAmount excludes order-level tax and freight.
- Distinct counts must be recalculated within each filter context rather than summed across categories or periods.
- Average Order Value is a calculated ratio and must not be summed or averaged across reporting groups without appropriate weighting.
- Under a product filter, Average Order Value reflects selected product sales divided by orders containing those products.
- Products without transactions remain in the product dimension.
- Customers without transactions remain in the customer dimension.
- Sales analysis uses OrderDate as the active date relationship.
- Partial reporting years affect annual growth comparisons.
- No explicit reporting currency has been assigned to the dashboard measures.
- Logical data types describe the analytical meaning of the columns rather than an exhaustive inventory of physical SQL and Power BI storage types.

## 12. Related Documentation

- [Solution Architecture](architecture.md)
- [Validation Report](validation-report.md)
- [Deployment Guide](deployment-guide.md)
- [Project Overview](../README.md)