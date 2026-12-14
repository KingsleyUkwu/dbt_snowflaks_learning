
{% snapshot product_snapshot %}

{{
    config(
        target_schema='SNAPSHOT',
        unique_key='PRODUCT_ID',
        strategy='check',
        check_cols=[
            'PRODUCT_NAME',
            'CATEGORY',
            'UNIT_PRICE',
            'QUANTITY',
            'SUPPLIER_NAME'
        ],
        invalidate_hard_deletes=True
    )
}}

SELECT
    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY,
    UNIT_PRICE,
    QUANTITY,
    SUPPLIER_NAME,
    UPDATED_AT
FROM {{ ref('product_transformed') }}

{% endsnapshot %}
