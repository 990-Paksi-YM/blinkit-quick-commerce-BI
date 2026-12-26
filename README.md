# Blinkit Quick-Commerce Business Intelligence Analysis

An exploratory Business Intelligence project focused on understanding the business performance of a quick-commerce grocery delivery operation. The analysis brings together business context, data modeling, SQL-based data preparation, margin trend analysis, statistical testing, operational performance, customer segmentation, and dashboard-driven recommendations.

> **Project context:** Final project — Dibimbing Business Intelligence Batch 17  
> **Author:** Paksi Yudha Mahendra  
> **Project type:** Business Intelligence / Exploratory Business Analysis  
> **Analysis period:** April 2023–October 2024 (19 months retained for the analysis)

---

## Table of contents

- [Project overview](#project-overview)
- [Business context](#business-context)
- [Business problem and objectives](#business-problem-and-objectives)
- [Dataset overview](#dataset-overview)
- [Data model](#data-model)
- [Methodology](#methodology)
- [Key findings](#key-findings)
- [Business recommendations](#business-recommendations)
- [Dashboard](#dashboard)
- [Repository structure](#repository-structure)
- [Tools and technologies](#tools-and-technologies)
- [How to reproduce the work](#how-to-reproduce-the-work)
- [Limitations and validation notes](#limitations-and-validation-notes)
- [Project materials and references](#project-materials-and-references)

## Project overview

Blinkit is presented in this case study as a B2C, on-demand grocery delivery platform that uses small warehouses located close to customers to support fast delivery. The project examines business performance from four perspectives:

1. **Profitability** — revenue and margin performance, including changes in margin over time.
2. **Growth** — order growth over the observation period.
3. **Operational excellence** — delivery status and delivery-time performance.
4. **Customer satisfaction** — customer ratings and feedback.

The goal is to turn a multi-table transactional dataset into an analysis-ready data mart, assess selected performance trends, and communicate findings through a scorecard dashboard and business recommendations.

## Business context

The project describes a quick-commerce operating model involving customers, an app, micro-warehouses, and couriers. A simplified flow is shown below.

![Blinkit business process](assets/business_process.png)

The business model discussion in the presentation highlights fast delivery (10–20 minutes), customer groups such as urban households and busy professionals, inventory management and last-mile delivery as key activities, and product sales, delivery fees, subscriptions, and advertising as revenue streams.

## Business problem and objectives

The original project statement was:

> Identify and analyze the current state of the business and what it can do in the future.

This is a broad exploratory question rather than a narrowly scoped business decision. The analysis therefore organizes the investigation around the four performance pillars below. A stronger next iteration should translate each pillar into a specific decision question, metric definition, owner, and action threshold.

| Pillar | Analytical focus | Example questions |
|---|---|---|
| Profitability | Revenue and margin | How has margin changed over time? Which product categories contribute the most margin? |
| Growth | Order trend | How has order activity changed month to month? |
| Operational excellence | Delivery performance | What proportion of orders are on time, slightly delayed, or significantly delayed? |
| Customer satisfaction | Rating and feedback | What does the rating distribution indicate about customer experience? |

## Dataset overview

The presentation describes approximately **5,000 order records** covering **March 2023 to November 2024**. The first and last months were excluded from the trend analysis because their monthly record counts differed from the other months. The retained analysis window is **April 2023 to October 2024**, or 19 months.

The data model diagram contains the following source entities:

- `orders`
- `order_items`
- `products`
- `customers`
- `customer_feedback`
- `delivery_performance`
- `inventory`
- `marketing_performance`
- `cube_blinkit_data` (analysis-ready table)

**Data source:** [Add the original dataset URL and its license/usage terms.] The source URL and license were not recoverable from the supplied project materials, so they must be added before public release.

**Data availability:** The raw CSV dataset was not included with the supplied files. For that reason, the repository does not contain customer-level or transaction-level records. Add the dataset locally under `data/raw/` or `data/processed/` only after checking that redistribution is permitted.

## Data model

The project uses a relational model to connect order, customer, product, delivery, feedback, inventory, and marketing information. The supplied ERD is included below.

![Blinkit entity relationship diagram](assets/entity_relationship_diagram.png)

A derived table named `cube_blinkit_data` is intended to combine order-item, order, product, customer, delivery, and feedback attributes for analysis. See [`docs/data_model.md`](docs/data_model.md) for the entities and the important grain considerations.

## Methodology

The project presentation documents the following workflow:

1. **Business and process understanding** — review the quick-commerce business model and order fulfillment process.
2. **Data understanding** — inspect the available entities, relationships, and observation period.
3. **Data preprocessing** — exclude March 2023 and November 2024 from the monthly trend window and create a consolidated data table.
4. **Metric preparation** — derive revenue, margin-related fields, and other cost/opportunity-loss fields in SQL.
5. **Trend analysis** — examine month-to-month margin movement and fit an OLS trend line.
6. **Hypothesis testing** — use Ordinary Least Squares (OLS) and the Mann–Kendall (MK) trend test to assess whether an apparent decline is statistically supported.
7. **Business analysis** — review product category profitability, customer segment performance, and delivery performance.
8. **Communication** — summarize the results in a scorecard dashboard and recommendations.

More detail is available in [`docs/methodology.md`](docs/methodology.md).

## Key findings

The following figures are transcribed from the final presentation and have **not** been recalculated against the source dataset in this repository.

### Margin trend

- Margin volatility over the 19-month analysis window was reported as **5.01%**.
- The presentation describes the month-to-month margin trend as broadly flat/stagnant.
- A declining trendline slope of **-12.04** was reported.
- The hypothesis-testing slide displays **0.216** for MK and **0.363** for OLS, and concludes that the apparent decline may be due to random fluctuations. The exact meaning of these two displayed values and the p-value threshold need to be reconciled before treating this as a final statistical conclusion.

### Product categories

The presentation recommends focusing attention on four product categories identified as the most profitable:

- Pet Care
- Fruits & Vegetables
- Snacks & Munchies
- Personal Care

The proposed implication is to align product focus and inventory attention with the categories that contribute more profit. Category-level contribution should be revalidated with a clearly defined margin measure before operational changes are made.

### Marketing and customer segments

The presentation notes that the Premium customer segment did not have the highest repeat-order rate, total-order measure, or ROAS, and recommends focusing advertising and promotions on this segment. This should be treated as a hypothesis for further testing, not an automatic budget-allocation rule: compare incremental contribution, conversion, retention, and acquisition cost by segment before shifting spend.

### Delivery performance

The presentation reports the following monthly average delivery-status mix:

| Delivery status | Share |
|---|---:|
| On-time | 69.53% |
| Slightly delayed | 20.60% |
| Significantly delayed | 9.87% |

It also reports average delivery-time differences versus target of 0.02 minutes for on-time, 10.48 minutes for slightly delayed, and 22.86 minutes for significantly delayed orders. These definitions and calculations should be checked against the source columns before operational decisions are made.

See [`docs/findings_and_recommendations.md`](docs/findings_and_recommendations.md) for the interpretation and validation points.

## Business recommendations

Based on the analysis presented, the project proposes:

1. **Product and inventory:** prioritize review of the four product categories identified as the most profitable, while validating stock availability, shelf life, stockout risk, and category-level margin.
2. **Marketing:** investigate whether the Premium customer segment can generate stronger repeat purchases and ROAS through targeted campaigns; use incremental profitability to evaluate the result.
3. **Delivery operations:** monitor on-time delivery and delay severity together with average delay minutes, distance, delivery partner, and reason for delay.
4. **Profitability management:** maintain a consistent margin definition and monitor margin trend alongside order growth and operational cost drivers.

These are analytical recommendations for further investigation. They are not claims that an intervention has already been implemented or that its impact has been measured.

## Dashboard

The scorecard shown in the final presentation is organized into four pillars:

- Profitability — Effective Margin Rate over time
- Growth — Order Growth Rate over time
- Operational Excellence — On-Time Delivery Rate over time
- Customer Satisfaction — Average Rating and rating distribution

![Dashboard preview](assets/dashboard_preview.png)

**Live dashboard:** [Add your published dashboard URL here.]  
Before publishing, verify that the dashboard is accessible to intended viewers and does not expose customer-level or confidential information.

## Repository structure

```text
blinkit-quick-commerce-bi/
├── README.md
├── .gitignore
├── requirements.txt
├── assets/
│   ├── business_process.png
│   ├── entity_relationship_diagram.png
│   └── dashboard_preview.png
├── data/
│   ├── README.md
│   ├── raw/
│   └── processed/
├── docs/
│   ├── data_model.md
│   ├── methodology.md
│   └── findings_and_recommendations.md
├── notebooks/
│   └── 01_data_loading_and_profile.ipynb
├── reports/
│   └── final_project_presentation.pdf
└── sql/
    └── 01_create_cube_data.sql
```

## Tools and technologies

- **SQL** — relational joins, data transformation, calculated fields, and analysis-table preparation.
- **Python / Pandas / Jupyter Notebook** — a portable starter notebook for loading and profiling the analysis-ready CSV.
- **Statistical methods** — Ordinary Least Squares (OLS) and Mann–Kendall trend test, as documented in the presentation.
- **Dashboarding** — scorecard dashboard shown in the final presentation. Add the actual dashboard platform and URL after confirming them.

The supplied notebook currently contains only a data-loading attempt. The notebook included in this repository is a reproducible starter template, not a reproduction of the full statistical analysis.

## How to reproduce the work

### 1. Clone the repository

```bash
git clone https://github.com/<your-username>/blinkit-quick-commerce-bi.git
cd blinkit-quick-commerce-bi
```

### 2. Set up Python

```bash
python -m venv .venv
```

Activate the environment:

```bash
# Windows PowerShell
.venv\Scripts\Activate.ps1

# macOS / Linux
source .venv/bin/activate
```

Install the suggested dependencies:

```bash
pip install -r requirements.txt
```

### 3. Add the dataset locally

Place the analysis-ready CSV at:

```text
data/processed/cube_blinkit_data.csv
```

Do not commit the CSV unless its license permits redistribution and it contains no personal or confidential information. See [`data/README.md`](data/README.md).

### 4. Run the notebook

```bash
jupyter notebook
```

Open `notebooks/01_data_loading_and_profile.ipynb` and run the cells from top to bottom. The notebook checks that the expected file exists and provides a basic data profile. It does not currently recreate every chart or statistical test in the original presentation.

### 5. Review the SQL

Open [`sql/01_create_cube_data.sql`](sql/01_create_cube_data.sql). Confirm the SQL dialect, database/schema names, source table names, and field names against the environment used for the original project before executing it.

## Limitations and validation notes

This repository documents the work represented in the supplied final-project presentation. The following items should be validated in a future iteration:

1. **Business problem scope:** the original problem statement is broad. Define a specific decision question for each analysis pillar.
2. **Month exclusions:** confirm whether March 2023 and November 2024 are incomplete periods or genuine low-volume months. Excluding them should be supported by data coverage checks, not only by different record counts.
3. **Statistical reporting:** the slides state a 0.05 significance criterion but later refer to `p-value > 0.005`. Confirm the exact p-values, test statistics, null/alternative hypotheses, and significance level.
4. **Data grain:** confirm whether the final cube is at order level or order-item level. Order-level fields such as `order_total` can be duplicated when joined to multiple item rows. Avoid summing those fields at item grain without an allocation or deduplication strategy.
5. **Margin definitions:** document the exact business definition of `margin`, `effective_margin`, `other_cost`, and `opportunity_loss`; validate units and aggregation logic.
6. **Marketing recommendation:** validate the Premium-segment recommendation using incremental profit, customer lifetime value, retention, and campaign economics.
7. **Reproducibility:** the original notebook references a personal local file path and currently errors when that file is unavailable. The included notebook is a starter template; the full analysis code and source data are not present in the supplied materials.
8. **Source and dashboard links:** add the dataset source/license and the live dashboard URL before making the repository public.

## Project materials and references

- [Final project presentation](reports/final_project_presentation.pdf)
- [Business process diagram](assets/business_process.png)
- [Entity relationship diagram](assets/entity_relationship_diagram.png)
- [Dashboard preview](assets/dashboard_preview.png)

---

*This repository is a portfolio case study based on an academic Business Intelligence final project. Blinkit is the subject of the case study; this repository does not claim to represent Blinkit's internal or official analysis.*
