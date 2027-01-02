# Return Analysis

## 1. Business Objective

The objective of this analysis is to investigate Samsung's product return and exchange performance across different product categories, individual products, sales channels, countries and geographical regions.

The analysis aims to identify products and markets with higher return rates, understand potential patterns in customer behaviour and identify areas requiring further investigation.

## 2. Business Questions

1. What percentage of Samsung transactions result in products being kept, returned or exchanged?
2. Which product categories have the highest return rates?
3. Which individual products contribute the most returns?
4. Do return rates differ across sales channels?
5. Are there geographical differences in product return behaviour?
6. Are returned products associated with lower customer ratings?
7. What areas should Samsung investigate to improve its return performance?

## 3. Overall Return Status Distribution

The initial analysis examined the distribution of transaction outcomes across the dataset.

| Return Status | Transactions | Percentage | Units Sold |
|---|---:|---:|---:|
| Kept | 13,315 | 85.90% | 31,323 |
| Returned | 1,427 | 9.21% | 3,432 |
| Exchanged | 758 | 4.89% | 1,825 |
| **Total** | **15,500** | **100%** | **36,580** |

### Key Findings

- 85.90% of transactions resulted in products being kept.
- 9.21% of transactions resulted in returns.
- 4.89% of transactions resulted in exchanges.
- Returns and exchanges combined account for 14.10% of transactions.

### Interpretation

Most Samsung transactions result in products being kept.

However, approximately 14.10% of transactions result in either returns or exchanges, making return performance an important area for further investigation.

The revenue associated with returned transactions should not automatically be treated as a financial loss. Actual refunds, recovered inventory and associated costs are not available in the dataset.

## 4. Return Rate by Product Category

The analysis compared return and exchange rates across Samsung's product categories.

### Key Findings

| Product Category | Transactions | Returns | Return Rate | Exchanges |
|---|---:|---:|---:|---:|
| Galaxy Z | 1,058 | 115 | **10.87%** | 47 |
| Galaxy Tab | 1,524 | 157 | 10.30% | 72 |
| Accessories | 2,101 | 198 | 9.42% | 127 |
| Galaxy Buds | 869 | 80 | 9.21% | 40 |
| Galaxy M | 861 | 79 | 9.18% | 47 |
| Galaxy S | 2,316 | 210 | 9.07% | 119 |
| Galaxy A | 1,892 | 171 | 9.04% | 87 |
| Appliances | 1,052 | 95 | 9.03% | 49 |
| Smart TV | 1,295 | 112 | 8.65% | 52 |
| Galaxy Watch | 1,486 | 124 | 8.34% | 73 |
| Monitor | 1,046 | 86 | 8.22% | 45 |

### Key Findings

- Galaxy Z recorded the highest return rate at 10.87%.
- Galaxy Tab followed with a return rate of 10.30%.
- Galaxy S recorded the highest absolute number of returns, with 210 transactions.
- Accessories recorded the highest number of exchanges, with 127 transactions, representing 6.04% of its transactions.

### Interpretation

Galaxy Z and Galaxy Tab have relatively higher return rates compared with the overall dataset return rate of 9.21%.

Galaxy S contributes the highest number of returns, partly because it also has the largest transaction volume among the categories.

These results suggest that Samsung should investigate both return percentages and absolute return counts when identifying products requiring attention.

## 5. Return Rate by Individual Product

Further analysis was conducted to identify individual products with relatively higher return rates.

### Highest Return Rates

| Product | Transactions | Returns | Return Rate |
|---|---:|---:|---:|
| Samsung 256GB MicroSD Card | 205 | 28 | **13.66%** |
| Samsung 11kg Washer-Dryer Combo | 201 | 26 | 12.94% |
| Samsung Galaxy Tab S8 Ultra | 183 | 23 | 12.57% |
| Samsung Galaxy S23 FE | 232 | 29 | 12.50% |
| Samsung Galaxy Watch 6 | 218 | 27 | 12.39% |
| Samsung Galaxy Z Flip 3 | 208 | 25 | 12.02% |
| Samsung Galaxy Z Flip 4 | 218 | 26 | 11.93% |

### Key Findings

- Samsung 256GB MicroSD Card recorded the highest return rate at 13.66%.
- Samsung Galaxy S23 FE recorded the highest absolute number of returns at 29.
- Samsung Galaxy Tab S9 FE recorded 22 returns from 250 transactions, giving an 8.80% return rate.

### Interpretation

A product with the highest return rate is not necessarily the product contributing the largest number of returns.

For example, the Samsung 256GB MicroSD Card has the highest observed return rate, while the Galaxy S23 FE contributes more returned transactions.

Both measures should be considered when prioritising further investigation.

Potential areas to investigate include product quality, compatibility, customer expectations and product-specific issues.

These are investigation hypotheses rather than confirmed causes of returns.

## 6. Return Rate by Sales Channel

The analysis compared product return performance across Samsung's seven sales channels.

| Sales Channel | Transactions | Returns | Return Rate | Average Rating |
|---|---:|---:|---:|---:|
| E-commerce Platform | 2,272 | 228 | **10.04%** | 3.74 |
| Authorized Reseller | 2,202 | 205 | 9.31% | 3.78 |
| Carrier Store | 2,188 | 203 | 9.28% | 3.73 |
| Online (Samsung.com) | 2,148 | 196 | 9.12% | 3.75 |
| Corporate / B2B | 2,245 | 204 | 9.09% | 3.75 |
| Third-Party Retailer | 2,224 | 197 | 8.86% | 3.73 |
| Samsung Store | 2,221 | 194 | **8.73%** | 3.73 |

### Key Findings

- E-commerce Platform recorded the highest return rate at 10.04%.
- Samsung Store recorded the lowest return rate at 8.73%.
- E-commerce Platform had 228 returned transactions.
- Customer ratings were relatively similar across all channels.

### Interpretation

E-commerce Platform recorded a higher return rate than Samsung Store, with a difference of 1.31 percentage points.

However, customer ratings were almost identical at 3.74 and 3.73 respectively.

This suggests that average customer ratings alone may not explain the differences in return performance.

### Potential Hypotheses

Several factors could contribute to differences between online and physical purchasing experiences:

- Online purchases may have different return convenience and policies.
- Physical stores allow customers to experience products before purchasing.
- Salesperson guidance may help customers select suitable products.
- Online purchases introduce delivery and fulfilment considerations.
- Product descriptions and promotional materials may influence customer expectations.

These factors require further investigation and have not been confirmed by the current dataset.

## 7. Return Rate by Sales Channel and Product Category

To investigate whether return performance differs by product type across sales channels, the analysis compared return rates within each channel and category.

### Selected Findings

| Product Category | E-commerce Platform | Samsung Store |
|---|---:|---:|
| Galaxy S | 11.75% | 9.52% |
| Galaxy Z | 14.47% | 7.74% |
| Galaxy Tab | 12.83% | 8.33% |
| Smart TV | 6.70% | 7.45% |
| Galaxy A | 8.54% | 7.69% |
| Galaxy Buds | 9.17% | 10.53% |

### Key Findings

- Galaxy S, Galaxy Z and Galaxy Tab recorded higher return rates through E-commerce Platform compared with Samsung Store.
- Smart TV recorded a slightly higher return rate through Samsung Store.
- Galaxy Buds also showed a different pattern, with Samsung Store recording a higher return rate.

### Interpretation

Return performance differs across both product categories and sales channels.

This suggests that online purchasing does not necessarily result in higher returns for every product category.

For example, premium and specialised products such as Galaxy Z and Galaxy Tab may warrant further investigation into product demonstrations, customer expectations and online product presentation.

However, differences in customer profiles, product mix and other factors may also contribute to these results.

## 8. Return Rate by Country

The analysis investigated geographical differences in product return behaviour across individual countries.

### Countries with the Highest Return Rates

| Country | Transactions | Returns | Return Rate |
|---|---:|---:|---:|
| Singapore | 270 | 36 | **13.33%** |
| Germany | 298 | 37 | 12.42% |
| Australia | 306 | 38 | 12.42% |
| Canada | 323 | 40 | 12.38% |
| China | 270 | 31 | 11.48% |
| Sweden | 279 | 32 | 11.47% |

### Countries with the Lowest Return Rates

| Country | Transactions | Returns | Return Rate |
|---|---:|---:|---:|
| Malaysia | 298 | 16 | **5.37%** |
| Belgium | 295 | 17 | 5.76% |
| India | 311 | 18 | 5.79% |
| Czech Republic | 297 | 18 | 6.06% |
| Ethiopia | 307 | 20 | 6.51% |

### Key Findings

- Singapore recorded the highest return rate at 13.33%.
- Malaysia recorded the lowest return rate at 5.37%.
- Canada recorded the highest absolute number of returns, with 40 transactions.
- Customer ratings were relatively similar across countries.

### Interpretation

Return rates vary across geographical markets.

Malaysia recorded a return rate considerably below the overall dataset average, while Singapore recorded a noticeably higher rate.

However, customer ratings alone do not appear sufficient to explain these geographical differences.

### Potential Areas for Further Investigation

- Local delivery and logistics infrastructure.
- Consumer protection and return policies.
- Market-specific customer expectations.
- Product availability and distribution.
- Sales channel distribution within each country.

These factors represent potential explanations, not established causes.

## 9. Return Rate by Geographical Region

The analysis also grouped countries into geographical regions.

| Region | Transactions | Returns | Return Rate |
|---|---:|---:|---:|
| Oceania | 601 | 65 | **10.82%** |
| Middle East | 589 | 63 | 10.70% |
| North America | 913 | 92 | 10.08% |
| Asia | 4,481 | 411 | 9.17% |
| Europe | 5,327 | 484 | 9.09% |
| South America | 1,470 | 130 | 8.84% |
| Europe/Asia | 607 | 53 | 8.73% |
| Africa | 1,512 | 129 | **8.53%** |

### Key Findings

- Oceania recorded the highest regional return rate at 10.82%.
- Africa recorded the lowest at 8.53%.
- Europe contributed the highest absolute number of returns, with 484 transactions.
- Regional average customer ratings ranged from 3.69 to 3.78.

### Interpretation

Return rates differ across geographical regions, although the differences are relatively moderate.

Europe contributed the highest absolute number of returns because it also had the highest number of transactions.

A mixed region label, `Europe/Asia`, was also identified and requires further investigation before final regional reporting.

### Data Quality Consideration

The `Europe/Asia` classification should be reviewed against the original country-to-region mapping.

It should not automatically be merged into Europe or Asia without verifying the correct classification.

## 10. Customer Ratings by Return Status

The final investigation compared customer ratings across kept, returned and exchanged transactions.

| Return Status | Transactions | Rated Transactions | Missing Ratings | Rating Coverage | Average Rating |
|---|---:|---:|---:|---:|---:|
| Kept | 13,315 | 9,631 | 3,684 | 72.33% | 3.74 |
| Returned | 1,427 | 1,059 | 368 | 74.21% | 3.75 |
| Exchanged | 758 | 559 | 199 | 73.75% | 3.75 |

### Key Findings

- Kept transactions recorded an average rating of 3.74.
- Returned transactions recorded an average rating of 3.75.
- Exchanged transactions also recorded an average rating of 3.75.
- Rating coverage was relatively consistent across all three return statuses.

### Interpretation

There is no meaningful descriptive difference in average customer ratings between kept, returned and exchanged transactions.

Interestingly, returned transactions recorded a slightly higher average rating than kept transactions.

This challenges the assumption that product dissatisfaction is necessarily the main reason behind returns.

Customers may return products for reasons unrelated to product quality, such as delivery issues, compatibility, purchasing decisions or other circumstances.

However, the dataset does not contain written reviews or actual return reasons, so these explanations remain hypotheses.

## 11. Overall Key Findings

The return analysis identified several important observations:

1. 85.90% of transactions resulted in products being kept, while 9.21% resulted in returns and 4.89% in exchanges.

2. Galaxy Z recorded the highest category-level return rate at 10.87%.

3. Galaxy S contributed the highest absolute number of category-level returns, with 210 transactions.

4. Samsung 256GB MicroSD Card recorded the highest individual product return rate at 13.66%.

5. Samsung Galaxy S23 FE recorded the highest individual product return count at 29.

6. E-commerce Platform recorded the highest overall sales-channel return rate at 10.04%.

7. Return performance differed across product categories and sales channels. Galaxy S, Galaxy Z and Galaxy Tab recorded higher observed return rates through E-commerce Platform compared with Samsung Store.

8. Singapore recorded the highest country-level return rate at 13.33%, while Malaysia recorded the lowest at 5.37%.

9. Oceania recorded the highest regional return rate at 10.82%, while Africa recorded the lowest at 8.53%.

10. Average customer ratings were almost identical across kept, returned and exchanged transactions.

## 12. Business Recommendations

### 12.1 Investigate Products with Higher Return Rates

Prioritise further investigation into products with relatively higher return rates.

Examples include:

- Samsung 256GB MicroSD Card.
- Samsung 11kg Washer-Dryer Combo.
- Samsung Galaxy Tab S8 Ultra.
- Samsung Galaxy S23 FE.

Investigate potential product quality, compatibility, customer expectations and after-sales issues.

### 12.2 Improve E-commerce Purchasing Experience

E-commerce Platform recorded the highest overall return rate.

Samsung should investigate:

- Product descriptions and product specifications.
- Product images and promotional materials.
- Delivery and fulfilment performance.
- Customer support and return procedures.
- Customer expectations before purchasing.

### 12.3 Investigate Product-Specific Channel Performance

Avoid treating all sales channels and product categories as having the same return behaviour.

Galaxy S, Galaxy Z and Galaxy Tab warrant further investigation within E-commerce Platform.

Compare their return patterns across other channels before deciding on channel-specific improvements.

### 12.4 Investigate Geographical Differences

Singapore, Oceania and several other markets recorded higher observed return rates.

Further investigation into local logistics, customer expectations, consumer protection policies and market conditions may help identify potential explanations.

### 12.5 Collect Customer Return Reasons

Implement more structured return-reason tracking to understand why products are returned or exchanged.

Potential categories could include:

- Product defects.
- Delivery damage.
- Compatibility issues.
- Product not meeting expectations.
- Incorrect purchase.
- Change of mind.

This information would allow Samsung to distinguish product-related problems from operational and customer-experience issues.

### 12.6 Monitor Returns and Exchanges Separately

Returns and exchanges represent different customer outcomes.

Samsung should monitor both metrics separately to better understand product performance and customer purchasing behaviour.

## 13. Data Limitations

### Missing Customer Identifiers

The dataset does not contain individual customer IDs.

Therefore, customer retention, repeat purchase rates, customer acquisition and individual purchasing history cannot be reliably analysed.

### Missing Return Reasons

The dataset contains return status but does not include specific customer return reasons or written product reviews.

The underlying causes of returns cannot be established from the available data.

### Missing Operational Information

Information such as delivery time, logistics performance, return processing time and customer support interactions is unavailable.

### Missing Product Cost Information

Product costs and operational expenses are not available.

Therefore, the financial impact of returns and exchanges cannot be accurately calculated.

### Small Product-Level Samples

Some product-level and channel-level combinations contain relatively few transactions.

Return rates based on small samples should be interpreted cautiously.

### Geographical Classification

The `Europe/Asia` regional classification requires verification before producing final regional comparisons.

### Observational Data

The dataset represents observed transactions rather than a controlled experiment.

Differences in return rates do not establish that any particular product, discount or sales channel caused the returns.

## 14. Conclusion

The return analysis identified differences in return performance across Samsung's product categories, individual products, sales channels, countries and geographical regions.

Galaxy Z recorded the highest category-level return rate, while Galaxy S contributed the largest absolute number of category-level returns.

At the individual product level, Samsung 256GB MicroSD Card recorded the highest return rate, while Samsung Galaxy S23 FE recorded the highest number of returns.

E-commerce Platform also recorded the highest overall sales-channel return rate, although further investigation showed that differences varied by product category.

Customer ratings were almost identical across kept, returned and exchanged transactions, suggesting that average ratings alone are insufficient to explain return behaviour.

Samsung should prioritise product-level investigation, improve the online purchasing experience and collect more detailed customer return information.

Further customer, product quality and operational data will be necessary to identify the underlying causes and develop effective corrective actions.

**Final business objective: Reduce avoidable returns, improve customer experience and strengthen product and operational performance.**