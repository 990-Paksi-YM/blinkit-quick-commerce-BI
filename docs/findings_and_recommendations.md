# Findings and recommendations

The figures below are transcribed from the final-project presentation. They have not been recalculated because the source CSV/database was not included in the supplied materials.

## 1. Margin trend

### Reported observations

- Margin volatility over 19 months: **5.01%**.
- Month-to-month margin trend: described as **flat/stagnant**.
- Overall trendline slope: **-12.04**.
- The final presentation concludes that the apparent decline may be due to random fluctuations.

### Interpretation

The original presentation interprets the business as being in a maturity/stagnant or momentum phase and recommends focusing on long-term profitability and efficiency rather than growth alone.

### Validation before publication

The hypothesis-testing slides need reconciliation. The criteria slide uses `p-value < 0.05`, while the result slide says `p-value > 0.005`. The values `0.216` (MK) and `0.363` (OLS) should be labelled precisely. If these are p-values, both exceed 0.05; however, the test outputs should be checked before making that statement definitive.

## 2. Product category

### Reported observation

The presentation identifies Pet Care, Fruits & Vegetables, Snacks & Munchies, and Personal Care as the four product categories with the highest profitability focus.

### Original recommendation

Focus product and inventory management attention on these four categories.

### Further analysis to strengthen the recommendation

- Define whether profitability means gross margin amount, margin percentage, or contribution after operating costs.
- Compare revenue, quantity sold, margin amount, margin rate, stockouts, spoilage, and inventory holding time by category.
- Validate that the category ranking is stable across months rather than driven by one unusual period.

## 3. Marketing and customer segment

### Reported observation

The presentation notes that the Premium segment does not have the highest repeat-order rate, total-order measure, or ROAS.

### Original recommendation

Focus ads, promotions, and related activities on the Premium customer segment and consider the opportunity to reduce marketing cost/spending.

### Further analysis to strengthen the recommendation

Treat this as a testable hypothesis. A segment with lower current ROAS is not automatically the best target for more budget. Compare incremental revenue and margin, customer acquisition cost, repeat purchase behavior, retention, customer lifetime value, and campaign conversion before recommending reallocation.

## 4. Delivery operations

### Reported delivery-status mix

| Delivery status | Monthly average share reported |
|---|---:|
| On-time | 69.53% |
| Slightly delayed | 20.60% |
| Significantly delayed | 9.87% |

The two delayed categories sum to approximately 30.47% of orders.

### Reported average delivery-time difference versus target

| Delivery status | Minutes reported |
|---|---:|
| On-time | 0.02 |
| Slightly delayed | 10.48 |
| Significantly delayed | 22.86 |

### Original recommendation

Monitor delivery performance as part of operational excellence and the quick-delivery value proposition.

### Further analysis to strengthen the recommendation

Break delay performance down by delivery partner, store/micro-warehouse, distance band, time of day, and delay reason. Confirm whether the reported minute values are actual minus promised time, an average of row-level differences, or an average of monthly averages.

## 5. Consolidated recommendation themes

1. **Protect profitability:** track margin with a consistent definition and investigate the main contributors to margin movement.
2. **Prioritize product/category economics:** review the four highlighted categories alongside inventory availability and product-level contribution.
3. **Test customer-segment marketing strategies:** measure incremental profitability rather than selecting a segment based only on historical ROAS or order rates.
4. **Improve delivery reliability:** identify operational drivers of slight and significant delays, then monitor outcomes by relevant operational dimensions.

These recommendations are proposed next steps, not measured intervention outcomes.
