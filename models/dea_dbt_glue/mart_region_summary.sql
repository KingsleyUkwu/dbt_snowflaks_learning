{{ config(
    materialized='table',
    database='DEA_DBT_GLUE',
    schema='ANALYTICS'
) }}

SELECT
    REGION,
    COUNT(*) AS TOTAL_COUNTRIES,
    SUM(POPULATION) AS TOTAL_POPULATION,
    SUM(AREA) AS TOTAL_AREA,
    ROUND(AVG(POPULATION), 2) AS AVG_POPULATION,
    ROUND(
        SUM(POPULATION) / NULLIF(SUM(AREA), 0), 2
    ) AS POPULATION_DENSITY

FROM {{ ref('stg_country_details') }}

GROUP BY REGION