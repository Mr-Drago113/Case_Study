{{ config(materialized='table', schema='open_notify_Gold') }}

WITH joined AS (
    SELECT
        p.fetched_at,
        d_c.craft_id,
        d_a.astronaut_id,
        p.total_people_reported,
        p.source
    FROM FIVETRAN_DATABASE.DBT_MKUMAR_OPEN_NOTIFY_SILVER.peopleinspace_silver p
    LEFT JOIN FIVETRAN_DATABASE.DBT_MKUMAR_OPEN_NOTIFY_GOLD.dim_craft d_c
        ON p.craft = d_c.craft
    LEFT JOIN FIVETRAN_DATABASE.DBT_MKUMAR_OPEN_NOTIFY_GOLD.dim_astronaut d_a
        ON p.astronaut_name = d_a.astronaut_name
)
SELECT
    fetched_at,
    craft_id,
    astronaut_id,
    total_people_reported,
    source
FROM joined
