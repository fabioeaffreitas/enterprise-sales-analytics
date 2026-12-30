# Data Quality and Validation Report

## 1. Executive Summary

| Property | Value |
|---|---|
| Project | Enterprise Sales Analytics |
| Validation completion date | 30 December 2026 |
| Environment | Local SQL Server and Power BI Desktop |
| Data source | AdventureWorks2025 |
| Technical acceptance | Approved |
| Independent environment deployment | Not tested |

The Enterprise Sales Analytics solution was validated through source profiling, analytical data reconciliation, referential integrity checks, semantic model verification, DAX measure testing, dimensional aggregation checks and interactive filter context testing.

The solution passed local technical acceptance.

## 2. Validation Objectives

The validation process was designed to establish:

- Completeness of the analytical dataset.
- Consistency between transactional and analytical data.
- Referential integrity between fact and dimension tables.
- Accuracy of business measures.
- Correctness of time intelligence calculations.
- Consistency of dimensional aggregations.
- Correct propagation of dashboard filters.
- Successful local data refresh.
- Consistency between saved SQL view definitions and deployed database objects.

## 3. Validation Methodology

SQL Server was used as the independent reference for analytical calculations implemented in Power BI.

The validation process included:

1. Source table profiling.
2. SQL analytical view verification.
3. Fact and dimension row count reconciliation.
4. Referential integrity testing.
5. SQL and DAX result comparison.
6. Annual and monthly sales reconciliation.
7. Product category and territory aggregation testing.
8. Individual and combined filter context testing.
9. Visual inspection of dashboard behaviour.
10. Local refresh testing.
11. SQL source code recovery and verification.
12. Final technical acceptance.

Financial-style analytical values were compared using the documented decimal precision. Displayed sales and average order values were reconciled to two decimal places.

## 4. Source Data Validation

### 4.1 Source Table Counts

| Source Table | Expected | Actual | Result |
|---|---:|---:|---|
| Sales.SalesOrderHeader | 31,465 | 31,465 | PASS |
| Sales.SalesOrderDetail | 121,317 | 121,317 | PASS |
| Sales.Customer | 19,820 | 19,820 | PASS |
| Production.Product | 504 | 504 | PASS |
| Sales.SalesTerritory | 10 | 10 | PASS |

### 4.2 Sales Order Header Profiling

| Metric | Validated Value |
|---|---:|
| Total Orders | 31,465 |
| Distinct Customers | 19,119 |
| First Order Date | 2022-05-30 |
| Last Order Date | 2025-06-29 |
| SubTotal | 109,846,381.4039 |
| TaxAmt | 10,186,974.4602 |
| Freight | 3,183,430.2518 |
| TotalDue | 123,216,786.1159 |

### 4.3 Sales Order Detail Profiling

| Metric | Validated Value |
|---|---:|
| Sales Order Lines | 121,317 |
| Distinct Orders | 31,465 |
| Distinct Products Sold | 266 |
| Units Sold | 274,914 |
| Line Sales | 109,846,381.399888 |

The analytical sales measure is based on sales order line amounts rather than TotalDue.

Order-level tax and freight are excluded from Total Sales.

The difference between header SubTotal and aggregated line sales is approximately 0.004012, which does not affect the reconciled two-decimal sales amount.

## 5. SQL Analytics Layer Validation

### 5.1 Schema Verification

| Property | Result |
|---|---|
| Schema Name | analytics |
| Schema Owner | dbo |
| Analytical Views | 4 |
| Verification | PASS |

### 5.2 Analytical Row Counts

| Analytical View | Expected | Actual | Result |
|---|---:|---:|---|
| vw_FactSales | 121,317 | 121,317 | PASS |
| vw_DimProduct | 504 | 504 | PASS |
| vw_DimCustomer | 19,820 | 19,820 | PASS |
| vw_DimTerritory | 10 | 10 | PASS |

### 5.3 Referential Integrity

| Validation Rule | Expected | Actual | Result |
|---|---:|---:|---|
| Total Fact Rows | 121,317 | 121,317 | PASS |
| Missing Product References | 0 | 0 | PASS |
| Missing Customer References | 0 | 0 | PASS |
| Missing Territory References | 0 | 0 | PASS |

No orphan fact records were identified against the three SQL dimensions.

## 6. Semantic Model Validation

| Validation Item | Result |
|---|---|
| Five model tables | PASS |
| Four active relationships | PASS |
| One-to-many cardinality | PASS |
| Single-direction filtering | PASS |
| Dedicated date dimension | PASS |
| Date table configuration | PASS |
| Calendar attribute sorting | PASS |

All four relationships propagate filters from their respective dimensions to FactSales.

![Validated Star Schema](../images/02_Star_Schema.png)

## 7. Business KPI Reconciliation

The six executive dashboard KPIs were reconciled against SQL Server reference queries.

| KPI | SQL Reference | Power BI | Result |
|---|---:|---:|---|
| Total Sales | 109,846,381.40 | 109,846,381.40 | PASS |
| Total Orders | 31,465 | 31,465 | PASS |
| Units Sold | 274,914 | 274,914 | PASS |
| Total Customers | 19,119 | 19,119 | PASS |
| Average Order Value | 3,491.07 | 3,491.07 | PASS |
| Products Sold | 266 | 266 | PASS |

**Result: 6 of 6 baseline KPIs reconciled.**

The Sales PY and Sales YoY % measures were validated separately through annual time intelligence testing.

## 8. Time Intelligence Validation

### 8.1 Annual Sales and Prior-Year Sales

| Year | Total Sales | Sales PY | Sales YoY % |
|---|---:|---:|---:|
| 2022 | 14,561,051.59 | Blank | Blank |
| 2023 | 31,604,921.95 | 14,561,051.59 | 117.05% |
| 2024 | 43,671,889.50 | 31,604,921.95 | 38.18% |
| 2025 | 20,008,518.36 | 43,671,889.50 | -54.18% |

SQL and DAX annual calculations were reconciled successfully.

The first and last reporting years contain partial-year data. Only the 2024 versus 2023 annual comparison represents two complete reporting years.

### 8.2 Monthly Sales Validation

| Validation Item | Result |
|---|---|
| Monthly Periods | 38 |
| First Period | 2022-05 |
| Last Period | 2025-06 |
| Monthly Sales Amounts Matched | 38/38 |
| Sales Amount Discrepancies | 0 |
| Validation Status | PASS |

Monthly sales and supporting aggregation metrics were reconciled during the original laboratory validation.

During the subsequent SQL script recovery verification, all 38 monthly sales amounts were compared again.

## 9. Dimensional Aggregation Validation

### 9.1 Sales by Product Category

| Category | Fact Rows | Orders | Products | Units | Total Sales |
|---|---:|---:|---:|---:|---:|
| Bikes | 40,031 | 18,368 | 97 | 90,268 | 94,651,172.70 |
| Components | 18,698 | 2,650 | 111 | 49,044 | 11,802,593.29 |
| Clothing | 21,394 | 9,877 | 34 | 73,670 | 2,120,542.52 |
| Accessories | 41,194 | 19,524 | 24 | 61,932 | 1,272,072.88 |

**Result: 20 of 20 numeric metrics reconciled during the original validation.**

Distinct order counts must not be summed across categories because an order may contain products from multiple categories.

### 9.2 Sales by Territory

| Territory | Fact Rows | Orders | Customers | Units | Total Sales |
|---|---:|---:|---:|---:|---:|
| Southwest | 25,644 | 6,224 | 4,565 | 59,105 | 24,184,609.60 |
| Canada | 19,064 | 4,067 | 1,677 | 49,381 | 16,355,770.45 |
| Northwest | 16,865 | 4,594 | 3,428 | 36,776 | 16,084,942.55 |
| Australia | 15,058 | 6,843 | 3,625 | 18,293 | 10,655,335.96 |
| Central | 5,832 | 385 | 69 | 19,493 | 7,909,009.01 |
| Southeast | 5,976 | 486 | 91 | 18,875 | 7,879,655.07 |
| United Kingdom | 10,426 | 3,219 | 1,951 | 20,099 | 7,670,721.04 |
| France | 9,088 | 2,672 | 1,844 | 19,906 | 7,251,555.65 |
| Northeast | 5,836 | 352 | 57 | 19,843 | 6,939,374.48 |
| Germany | 7,528 | 2,623 | 1,812 | 13,143 | 4,915,407.60 |

**Result: 50 of 50 numeric metrics reconciled.**

Territory identifiers, country codes and territory groups were also verified.

Minor differences when summing independently rounded group totals are expected and do not indicate underlying data discrepancies.

## 10. Filter Context Testing

### 10.1 Test Case Design

Six test cases were executed to validate individual and combined dashboard slicer selections.

| Test Case | Year | Category | Territory | Result |
|---|---|---|---|---|
| TC01 | All | All | All | PASS |
| TC02 | 2024 | All | All | PASS |
| TC03 | All | Bikes | All | PASS |
| TC04 | All | All | Canada | PASS |
| TC05 | 2024 | Bikes | All | PASS |
| TC06 | 2024 | Bikes | Canada | PASS |

SQL reference: 17_FilterContextValidation.sql.

### 10.2 Reconciled Sales and Order Metrics

| Test Case | Total Sales | Total Orders | Average Order Value |
|---|---:|---:|---:|
| TC01 | 109,846,381.40 | 31,465 | 3,491.07 |
| TC02 | 43,671,889.50 | 14,244 | 3,065.98 |
| TC03 | 94,651,172.70 | 18,368 | 5,153.05 |
| TC04 | 16,355,770.45 | 4,067 | 4,021.58 |
| TC05 | 36,313,572.48 | 7,593 | 4,782.51 |
| TC06 | 4,924,929.56 | 572 | 8,610.02 |

### 10.3 Reconciled Volume and Distinct Count Metrics

| Test Case | Units Sold | Total Customers | Products Sold |
|---|---:|---:|---:|
| TC01 | 274,914 | 19,119 | 266 |
| TC02 | 131,936 | 11,145 | 238 |
| TC03 | 90,268 | 9,719 | 97 |
| TC04 | 49,381 | 1,677 | 262 |
| TC05 | 37,776 | 5,796 | 79 |
| TC06 | 5,604 | 393 | 79 |

### 10.4 Test Summary

| Metric | Result |
|---|---:|
| Test Cases Executed | 6 |
| Test Cases Passed | 6 |
| Test Cases Failed | 0 |
| KPIs per Test Case | 6 |
| Total KPI Comparisons | 36 |
| Successful KPI Comparisons | 36 |
| KPI Discrepancies | 0 |
| Pass Rate | 100% |

Dashboard chart responses were also visually inspected under filter selections. Individual chart data points were not independently reconciled for every filter test case.

## 11. Product Classification Data Quality

### 11.1 Identified Condition

The product dimension contains products without category or subcategory assignments.

The analytical view represents missing classifications using the Unclassified label.

### 11.2 Investigation Results

| Category | Total Products | With Sales | Without Sales |
|---|---:|---:|---:|
| Bikes | 97 | 97 | 0 |
| Components | 134 | 111 | 23 |
| Clothing | 35 | 34 | 1 |
| Accessories | 29 | 24 | 5 |
| Unclassified | 209 | 0 | 209 |
| Total | 504 | 266 | 238 |

SQL reference: 18_UnclassifiedProductValidation.sql.

### 11.3 Resolution

The 209 unclassified products have no associated sales transactions.

The selected resolution was to:

- Preserve all 504 product dimension records.
- Preserve the original SQL view definitions.
- Preserve the fact table and DAX measures.
- Exclude Unclassified only from the dashboard category slicer.
- Restore the dashboard baseline and confirm unchanged KPIs.

This approach preserves analytical data completeness while improving the reporting experience.

## 12. SQL Source Code Verification

During final acceptance, SQL scripts that had not been retained locally were reconstructed.

The deployed view definitions were retrieved directly from SQL Server using sys.sp_helptext.

Differences were identified in reconstructed product and customer transformation logic.

The saved scripts were corrected to preserve the deployed view definitions.

CREATE OR ALTER VIEW was used in the saved scripts to support repeatable execution.

The deployed SQL views were not modified during this source code synchronisation activity.

### 12.1 Script Verification Register

| Script Range | Validation Area | Method |
|---|---|---|
| 01–04 | Source profiling | Execution and result comparison |
| 05 | Analytics schema | SQL catalogue inspection |
| 06–08 | Analytics views | Definition recovery and source synchronisation |
| 09–11 | Row counts, integrity and KPIs | Execution and reconciliation |
| 12–14 | Time intelligence | Execution and result verification |
| 15–16 | Dimensional aggregation | Execution and reconciliation |
| 17–18 | Filter context and classification | Original laboratory validation |

All 18 SQL scripts were retained in the project repository structure.

Verification was performed through execution, inspection, result comparison or developer confirmation, depending on the script.

The complete deployment sequence has not been executed against a separate clean environment.

## 13. Dashboard and Refresh Validation

| Validation Item | Result |
|---|---|
| Six executive KPI cards | PASS |
| Four analytical charts | PASS |
| Three dashboard slicers | PASS |
| Slicer interaction configuration | PASS |
| Baseline restored after testing | PASS |
| Local Power BI refresh | PASS |
| KPI values unchanged after refresh | PASS |
| Final PBIX saved | PASS |

![Validated Executive Overview](../images/01_Executive_Overview.png)

## 14. Validation Evidence

The following project artefacts support the validation process:

| Artefact | Location |
|---|---|
| SQL reference and validation queries | ../sql/ |
| Power BI semantic model and report | ../powerbi/EnterpriseSalesAnalytics.pbix |
| Executive dashboard screenshot | ../images/01_Executive_Overview.png |
| Star schema screenshot | ../images/02_Star_Schema.png |
| Solution architecture | architecture.md |
| Data dictionary | data-dictionary.md |

The validation results are consolidated in this report. Separate screenshots of every test execution are not included in the repository.

## 15. Known Limitations

- The source dataset contains partial reporting years.
- Annual growth comparisons involving partial years require caution.
- The monthly sales visual uses horizontal scrolling.
- No explicit reporting currency has been assigned.
- Validation was performed in a local development environment.
- Independent environment deployment has not been tested.
- Automated regression testing and production monitoring are not implemented.
- Performance benchmarking, security testing and production-scale load testing are outside the current validation scope.

## 16. Final Technical Acceptance

| Acceptance Area | Status |
|---|---|
| Source Data Validation | Approved |
| SQL Analytics Layer | Approved |
| Semantic Model | Approved |
| DAX Business Measures | Approved |
| Dashboard Functionality | Approved |
| Filter Context Testing | Approved |
| Local Refresh | Approved |
| SQL Source Code Verification | Approved |
| Local Technical Acceptance | Approved |

**Final result: APPROVED**

The Enterprise Sales Analytics solution meets the defined technical acceptance criteria for the local portfolio implementation.

Acceptance date: 30 December 2026.

## 17. Related Documentation

- [Solution Architecture](architecture.md)
- [Data Dictionary](data-dictionary.md)
- [Deployment Guide](deployment-guide.md)
- [Project Overview](../README.md)

## 18. Security, Privacy and Licensing Review

**Review date:** 30 December 2026.

### 18.1 Security Review Results

| Validation Area | Result |
|---|---|
| SQL scripts scanned | 18/18 |
| SQL sensitive pattern matches | 0 |
| Power BI data source | Local AdventureWorks2025 |
| Authentication method | Windows |
| Power Query definitions reviewed | 4/4 |
| Imported data provenance | AdventureWorks2025 sample data |
| PBIX file size | Approximately 3 MB |
| Screenshots visually reviewed | 2/2 |
| Documentation and configuration files scanned | 6/6 |
| Documentation sensitive pattern matches | 0 |
| Third-party licensing | MIT license notice included |
| Microsoft attribution | Included in README |

### 18.2 Security Findings and Corrective Actions

| Finding ID | Description | Resolution |
|---|---|---|
| SEC-001 | Connection encryption disabled | Accepted local laboratory limitation |
| SEC-002 | Data privacy level set to None | Accepted local laboratory limitation |
| DOC-001 | Missing architecture.md | Document recovered and security scan repeated successfully |

### 18.3 Security Scope and Limitations

The security review included pattern-based file scanning, visual inspection, Power BI configuration review and developer confirmation.

The FactSales Power Query definition was directly inspected. The remaining three Power Query definitions were confirmed by the developer.

The imported data was confirmed to originate exclusively from the AdventureWorks2025 sample database.

The security review does not constitute a comprehensive security audit, binary file inspection or production security certification.

Screenshot metadata was not independently inspected.

Connection encryption and privacy level settings remain documented limitations of the local development environment.

Production deployments require appropriate encryption, certificate management, data classification and security controls.

### 18.4 Third-Party Licensing

The Microsoft SQL Server Samples MIT license notice is retained in the repository as [THIRD-PARTY-LICENSE.txt](../THIRD-PARTY-LICENSE.txt).

Microsoft attribution is included in the project README.

### 18.5 Security Acceptance

The reviewed project artefacts are considered suitable for public portfolio publication within the documented review scope and subject to final repository verification.

This acceptance applies to the local educational implementation and does not imply production security readiness.