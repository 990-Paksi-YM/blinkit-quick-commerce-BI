# Methodology

This document records the workflow described in the final-project presentation and separates documented steps from items that still need validation.

## 1. Business understanding

The case study describes Blinkit as a B2C on-demand grocery delivery platform using small warehouses close to consumers. The process diagram covers customer registration and ordering, nearest micro-warehouse selection, picking and packing, courier pickup, delivery, and customer feedback.

The original problem statement asks to identify and analyze the current state of the business and what it can do in the future. The presentation's recommendations are grouped into profitability, efficiency, and operational performance.

## 2. Data understanding

The presentation reports approximately 5,000 order records across March 2023–November 2024. The ERD shows entities for orders, order items, products, customers, feedback, delivery performance, inventory, and marketing performance.

## 3. Data preprocessing

The presentation excludes March 2023 and November 2024 from the monthly trend analysis because their record counts differ from the other months. This leaves April 2023–October 2024, a 19-month period.

**Validation needed:** confirm whether the first and last months are partial extracts, data-loading gaps, or actual low-volume months. A different monthly count by itself is not sufficient evidence that a period should be removed.

## 4. SQL transformation and derived metrics

The SQL screenshot shows a `CREATE OR REPLACE TABLE` statement creating `cube_data` from joins across order items, products, orders, customers, customer feedback, and delivery performance. The query derives fields including:

- `revenue` = `quantity * unit_price`
- `real_margin_percentage` = `margin_percentage / 100`
- `margin_unit` = `unit_price * real_margin_percentage`
- `margin` = `quantity * margin_unit`
- `other_cost` = `order_total - revenue`
- `effective_revenue` = `order_total`
- `effective_margin` = `(order_total / quantity) * real_margin_percentage * quantity`
- `opportunity_loss` = absolute value of negative `other_cost`; otherwise zero

The supplied SQL is transcribed into [`../sql/01_create_cube_data.sql`](../sql/01_create_cube_data.sql). Verify the SQL dialect and all business definitions before execution.

**Important:** `order_total` is likely an order-level value while the joined table may be at order-item grain. The `effective_revenue`, `effective_margin`, `other_cost`, and `opportunity_loss` formulas must be reviewed for duplicated order-level measures and correct allocation logic.

## 5. Trend analysis

The presentation reviews monthly margin over 19 months and reports:

- Margin volatility: 5.01%.
- Month-to-month trend: described as flat/stagnant.
- Linear trendline slope: -12.04.

The presentation interprets the business as being in a momentum/maturity or stagnant phase. This is the original project's interpretation, not an independently verified business lifecycle classification.

## 6. Hypothesis testing

The question in the presentation is whether the apparent margin decline is a real trend or random fluctuation. It documents two methods:

- Ordinary Least Squares (OLS)
- Mann–Kendall Trend Test (MK)

The criteria slide specifies a p-value threshold of 0.05. The result slide displays MK = 0.216 and OLS = 0.363 and states that the p-value from both methods is greater than 0.005. The exact output labels and threshold are inconsistent across the slides.

**Validation needed:** retrieve the original test output and confirm (a) the MK statistic and p-value, (b) the OLS coefficient and p-value, (c) the significance threshold, (d) the test assumptions, and (e) whether a one-sided or two-sided test was used. Do not report the test as conclusive until these details are confirmed.

## 7. Business analysis

The presentation includes three recommendation areas:

- **Product:** four product categories are identified as the most profitable — Pet Care, Fruits & Vegetables, Snacks & Munchies, and Personal Care.
- **Marketing/customer segment:** the Premium segment is highlighted for targeted ads and promotions, despite the presentation noting that selected performance measures were not the highest for this segment.
- **Operations:** delivery status and average delivery time versus target are reviewed.

## 8. Dashboard and communication

The dashboard screenshot shows four scorecard pillars:

1. Profitability — Effective Margin Rate over time.
2. Growth — Order Growth Rate over time.
3. Operational Excellence — On-Time Delivery Rate over time.
4. Customer Satisfaction — Average Rating and rating distribution.

A live dashboard URL and the dashboard platform should be added to the repository after confirmation.
