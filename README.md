
# DEA Data Engineering Project — dbt and Snowflake

## Project Overview
This project demonstrates customer data transformation,
historical change tracking, and data quality validation
using dbt and Snowflake.

## Data Pipeline Architecture
MySQL (source) → AWS Glue → Amazon S3 → Snowflake → dbt

The AWS ingestion and loading components are part of
the broader DEA pipeline and are documented separately
from the dbt transformations verified here.

## dbt Models
1. stg_customers
   - Prepares customer records for downstream processing.

2. customers_snapshot
   - Implements Slowly Changing Dimension Type 2 (SCD2).
   - Tracks changes to FIRST_NAME, LAST_NAME, and EMAIL.
   - Maintains historical records with DBT_VALID_FROM
     and DBT_VALID_TO.

3. dim_customers_current
   - Selects only currently active customer records.
   - Provides one current record per CUSTOMER_ID.

## Validation Results
- Snapshot history verified.
- 7 snapshot records: 4 active and 3 historical.
- Current customer dimension contains 4 records.
- No duplicate CUSTOMER_ID values.
- Unique and not-null dbt tests passed.
- dbt build completed successfully.
- Model lineage verified in dbt Studio.

## Technologies
- MySQL
- AWS Glue
- Amazon S3
- Snowflake
- dbt Cloud
- SQL
- Git version control

## Project Status
dbt SCD2 snapshot, current customer dimension,
and validation completed successfully.

---

## AWS Glue, Snowflake and dbt — Data Engineering Pipeline

### Project Overview

Implemented an end-to-end cloud data engineering pipeline
for ingesting, transforming, validating and aggregating
country-level data into analytics-ready datasets.

### Data Pipeline Architecture

REST API → AWS Glue → Amazon S3 → Snowflake RAW
→ dbt STAGING → dbt ANALYTICS

### Key Implementations

- AWS Glue-based data ingestion and processing.
- Amazon S3 cloud data storage.
- Snowflake data warehouse integration.
- Transformation of semi-structured JSON into relational data.
- Modular SQL transformations using dbt.
- Custom Snowflake schema naming using Jinja macros.
- Country-level staging and regional analytical aggregation.
- Automated data quality and integrity testing.
- GitHub version control and pull request management.

### dbt Transformation Models

| Model | Materialization | Purpose |
|---|---|---|
| stg_country_details | View | Extract and structure raw JSON country data |
| mart_region_summary | Table | Aggregate country data by geographical region |

### Data Quality Tests

- Country code uniqueness.
- Country code not-null validation.
- Country name not-null validation.
- Region uniqueness.
- Region not-null validation.

### Validation Results

| Validation Metric | Result |
|---|---|
| Country and territory records | 250 |
| Unique country codes | 250 |
| Null country codes | 0 |
| Geographical regions | 6 |
| Successful dbt models | 2 |
| Successful data quality tests | 5 |
| Total successful build operations | 7 |
| Warnings | 0 |
| Errors | 0 |

### Technologies Used

- AWS Glue
- Amazon S3
- Snowflake
- dbt Cloud
- SQL
- JSON
- Jinja
- YAML
- Git and GitHub

### Project Status

Completed and successfully validated on December 14, 2026.

The selected dbt build completed with 7 successful
operations, zero warnings and zero errors.

Source code committed to GitHub and successfully
merged into the main branch through Pull Request #3.
