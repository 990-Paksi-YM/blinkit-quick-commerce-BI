-- Blinkit Quick-Commerce BI Final Project
-- Transcribed from the SQL screenshot attached to the project presentation.
-- IMPORTANT: Confirm SQL dialect, database/schema names, source columns, and metric definitions
-- against the original execution environment before running this script.
-- The three-part object name "data".main.cube_data appears to use a database.schema.table pattern.

CREATE OR REPLACE TABLE "data".main.cube_data AS
WITH db AS (
    SELECT
        order_id,
        order_date,
        customer_id,
        area,
        registration_date,
        customer_segment,
        product_id,
        category,
        brand,
        shelf_life_days,
        delivery_partner_id,
        store_id,
        promised_time,
        actual_time,
        delivery_time_minutes,
        distance_km,
        delivery_status,
        reasons_if_delayed,
        order_total,
        quantity,
        unit_price,
        revenue,
        margin_percentage,
        real_margin_percentage,
        (unit_price * real_margin_percentage) AS margin_unit,
        payment_method,
        rating,
        feedback_category,
        sentiment
    FROM (
        SELECT
            o.order_id,
            r.order_date,
            c.customer_id,
            c.area,
            c.registration_date,
            c.customer_segment,
            o.product_id,
            p.category,
            p.brand,
            p.shelf_life_days,
            d.delivery_partner_id,
            r.store_id,
            d.promised_time,
            d.actual_time,
            d.delivery_time_minutes,
            d.distance_km,
            d.delivery_status,
            d.reasons_if_delayed,
            r.order_total,
            o.quantity,
            o.unit_price,
            (o.quantity * o.unit_price) AS revenue,
            p.margin_percentage,
            (p.margin_percentage / 100) AS real_margin_percentage,
            r.payment_method,
            f.rating,
            f.feedback_category,
            f.sentiment
        FROM "data".main.blinkit_order_items AS o
        LEFT JOIN "data".main.blinkit_products AS p
            ON o.product_id = p.product_id
        RIGHT JOIN "data".main.blinkit_orders AS r
            ON o.order_id = r.order_id
        LEFT JOIN "data".main.blinkit_customers AS c
            ON r.customer_id = c.customer_id
        LEFT JOIN "data".main.blinkit_customer_feedback AS f
            ON r.order_id = f.order_id
        LEFT JOIN "data".main.blinkit_delivery_performance AS d
            ON r.order_id = d.order_id
        WHERE DATE_TRUNC('month', r.order_date) <> '2023-03-01'
          AND DATE_TRUNC('month', r.order_date) <> '2024-11-01'
    ) AS joined_source
),
db2 AS (
    SELECT
        order_id,
        order_date,
        customer_id,
        area,
        registration_date,
        customer_segment,
        product_id,
        category,
        brand,
        shelf_life_days,
        delivery_partner_id,
        store_id,
        promised_time,
        actual_time,
        delivery_time_minutes,
        distance_km,
        delivery_status,
        reasons_if_delayed,
        order_total,
        quantity,
        unit_price,
        revenue,
        margin_percentage,
        real_margin_percentage,
        margin_unit,
        (quantity * margin_unit) AS margin,
        (order_total - revenue) AS other_cost,
        payment_method,
        rating,
        feedback_category,
        sentiment
    FROM db
)
SELECT
    order_id,
    order_date,
    customer_id,
    area,
    registration_date,
    customer_segment,
    product_id,
    category,
    brand,
    shelf_life_days,
    delivery_partner_id,
    store_id,
    promised_time,
    actual_time,
    delivery_time_minutes,
    distance_km,
    delivery_status,
    reasons_if_delayed,
    order_total,
    quantity,
    unit_price,
    revenue,
    margin_percentage,
    real_margin_percentage,
    margin_unit,
    margin,
    order_total AS effective_revenue,
    (order_total / quantity) * real_margin_percentage * quantity AS effective_margin,
    other_cost,
    CASE
        WHEN other_cost < 0 THEN ABS(other_cost)
        ELSE 0
    END AS opportunity_loss,
    payment_method,
    rating,
    feedback_category,
    sentiment
FROM db2;

-- Validation checklist before using the output:
-- 1. Confirm the final table grain (order or order item).
-- 2. Check whether order_total is repeated across multiple item rows.
-- 3. Check whether customer_feedback and delivery_performance have one row per order.
-- 4. Confirm whether quantity can be zero before dividing by quantity.
-- 5. Validate the business meaning and aggregation behavior of margin, effective_margin,
--    other_cost, and opportunity_loss.
-- 6. Confirm that excluding March 2023 and November 2024 is justified by source-data coverage.
