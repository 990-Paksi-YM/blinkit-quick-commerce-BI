# Data model and analytical grain

## Overview

The supplied entity relationship diagram shows operational, customer, product, delivery, feedback, inventory, and marketing entities. The analysis also uses a derived table called `cube_blinkit_data`.

## Entities shown in the ERD

| Entity | Fields shown in the diagram (representative, not exhaustive) | Role in the case study |
|---|---|---|
| `orders` | `order_id`, `customer_id`, `order_date`, promised/actual delivery time, delivery status, `order_total`, payment method, delivery partner, store | Order-level transaction and fulfillment details |
| `order_items` | `order_id`, `product_id`, `quantity`, `unit_price` | Product lines within an order |
| `products` | `product_id`, product name, category, brand, price, margin percentage, shelf-life and stock thresholds | Product attributes and margin assumptions |
| `customers` | `customer_id`, customer name, email, address, area, pincode, registration date, customer segment | Customer attributes and segmentation |
| `customer_feedback` | feedback ID, order ID, customer ID, rating, feedback text/category, sentiment, feedback date | Customer feedback and satisfaction |
| `delivery_performance` | order ID, delivery partner, promised/actual time, delivery minutes, distance, status, delay reason | Delivery execution performance |
| `inventory` | product ID, date, stock received, damaged stock | Inventory activity |
| `marketing_performance` | campaign ID/name, date, target audience, channel, impressions, clicks, conversions, spend, revenue generated, ROAS | Campaign performance |
| `cube_blinkit_data` | combined order, customer, product, delivery, and feedback attributes plus derived measures | Analysis-ready table shown in the project |

## Process and relationships

The ERD indicates that orders connect to customers and order items; order items connect to products; feedback and delivery performance connect to orders; and the consolidated cube brings selected attributes together for analysis. Refer to [`../assets/entity_relationship_diagram.png`](../assets/entity_relationship_diagram.png) for the supplied diagram.

## Important grain considerations

The SQL screenshot joins `order_items` to `orders`, products, customers, feedback, and delivery-performance data. Because an order can contain multiple product lines, the resulting table is likely at **order-item grain** (one row per order and product line), unless the source data or join logic establishes otherwise.

This matters because fields such as `order_total` are typically order-level measures. If an order has three item rows, the order total may appear three times after the join. Summing that repeated field would overstate revenue.

Before using the cube for a dashboard or aggregation, document and test:

- The intended primary key / unique grain of the cube.
- Whether `order_id` alone is unique. If not, whether `(order_id, product_id)` or a line-item key is the correct key.
- Whether feedback and delivery tables contain exactly one row per order. Multiple feedback or delivery rows could multiply item rows further.
- Which measures are additive at item grain and which remain order-level.
- Whether order-level amounts need to be allocated to items or aggregated in a separate order-level table.

## Suggested validation queries

Adapt the syntax to the database engine used by the project.

```sql
-- Check whether the source order_items table has multiple rows per order.
SELECT
    order_id,
    COUNT(*) AS item_rows
FROM order_items
GROUP BY order_id
HAVING COUNT(*) > 1;
```

```sql
-- Check whether order_id uniquely identifies rows in the derived cube.
SELECT
    order_id,
    COUNT(*) AS cube_rows
FROM cube_blinkit_data
GROUP BY order_id
HAVING COUNT(*) > 1;
```

```sql
-- Compare row count with distinct order count.
SELECT
    COUNT(*) AS row_count,
    COUNT(DISTINCT order_id) AS distinct_orders
FROM cube_blinkit_data;
```

These checks are recommendations for validation; they have not been run because the source database and dataset were not included.
