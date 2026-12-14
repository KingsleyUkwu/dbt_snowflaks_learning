{{ config(
    materialized='view',
    database='DEA_DBT_GLUE',
    schema='STAGING'
) }}

SELECT
    RAW_DATA:name:common::STRING AS COUNTRY_NAME,
    RAW_DATA:cca3::STRING AS COUNTRY_CODE,
    RAW_DATA:region::STRING AS REGION,
    RAW_DATA:subregion::STRING AS SUBREGION,
    RAW_DATA:population::NUMBER AS POPULATION,
    RAW_DATA:area::FLOAT AS AREA

FROM {{ source('country_raw', 'country_details') }}