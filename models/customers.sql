{{ config(materialized='table') }}

WITH customers AS (
    SELECT
        id AS customer_id,
        first_name,
        last_name
    FROM {{ source('hevo', 'RAW_CUSTOMERS') }}
),

orders AS (
    SELECT
        user_id                 AS customer_id,
        MIN(order_date)         AS first_order,
        MAX(order_date)         AS most_recent_order,
        COUNT(id)               AS number_of_orders
    FROM {{ source('hevo', 'RAW_ORDERS') }}
    GROUP BY user_id
),

payments AS (
    SELECT
        o.user_id               AS customer_id,
        SUM(p.amount)           AS customer_lifetime_value
    FROM {{ source('hevo', 'RAW_PAYMENTS') }} p
    JOIN {{ source('hevo', 'RAW_ORDERS') }} o
        ON p.order_id = o.id
    GROUP BY o.user_id
)

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.first_order,
    o.most_recent_order,
    COALESCE(o.number_of_orders, 0) AS number_of_orders,
    COALESCE(p.customer_lifetime_value, 0) AS customer_lifetime_value
FROM customers c
LEFT JOIN orders   o ON c.customer_id = o.customer_id
LEFT JOIN payments p ON c.customer_id = p.customer_id