# Contoso Retail Revenue Decline Diagnostic Analysis (SQL)

## Business Context
This project analyzes Contoso’s retail revenue performance using transactional sales data from **2015 to April 2024** (data available up to **20 April 2024**).

The objective is to **diagnose the drivers of the 2023 revenue decline** by answering three core business questions:

1. **Where** did revenue decline? (category & product mix)
2. **Who** drove the decline? (customer acquisition vs retention)
3. **Why** did customers spend less? (volume vs AOV effects)

All analysis is conducted using SQL with a focus on **business-relevant decomposition**, avoiding over-segmentation.

---

## Data Overview
- Source: Transaction-level sales data
- Revenue definition:  
  `quantity × netprice × exchangerate`
- Customer definition:
  - **New customers**: first-ever purchase occurs in that year
  - **Returning customers**: purchased in at least one prior year
- Note: **2024 data is partial** and excluded from conclusions

---

## 1. Overall Revenue Trend

| Year | Total Revenue  | Revenue Growth (%) |
|------|----------------|--------------------|
| 2015 | 7.37M          | -                  |
| 2016 | 10.38M         | 40.9%              |
| 2017 | 13.22M         | 27.3%              |
| 2018 | 24.67M         | 86.6%              |
| 2019 | 31.8M          | 29.0%              |
| 2020 | 11.2M          | -64.7%             |
| 2021 | 21.4M          | 90.4%              |
| 2022 | 44.9M          | 110.1%             |
| 2023 | 33.1M          | -26.2%             |

Key observations:
- Strong growth from **2015–2019**
- Sharp decline in **2020 (COVID-19)**
- Full recovery in **2021–2022**
- **Significant decline in 2023 (-26% YoY)**

Monthly revenue is volatile due to promotions and product mix effects.  
Therefore, analysis prioritizes **YoY comparisons and structural decomposition** rather than month-level noise.

![Monthly Revenue](images/Monthly%20revenue.jpg)
![12-Month Rolling Revenue](images/12-month%20rolling%20revenue.jpg)

---

## 2. Category-Level Revenue Decline (2022 → 2023)

### Revenue by Category

| Category    | Revenue 2022 | Revenue 2023 | Revenue Growth (%)  |
|-------------|---------------|---------------|-------------|
| Computers   | 17.86M        | 11.65M        | **-34.8%**  |
| Cell phones | 8.12M         | 6.00M         | -26.1%      |
| TV and Video| 5.82M         | 4.41M         | -24.1%      |
| Home Appliances             | 6.61M         | 5.92M         | -10.5%      |
| Music, Movies and Audio Books | 2.99M         | 2.18M         | -27.1%      |
| Cameras and camcorders      | 2.38M         | 1.98M         | -16.8%      |
| Audio                       | 766K          | 689K        | -10.2%      |
| Games and Toys              | 316K          | 270K        | -14.5%      |



### Contribution to Total Company Decline (2023)

| Category    |Revenue Change| % of Total Revenue Impact |
|-------------|--------------|--------------------|
| Computers   | -6.21M       | **~52.8%**         |
| Cell phones | -2.12M       | ~18.0%             |
| TV and Video| -1.40M       | ~11.9%             |
| Others      | -2.02M       | ~17.3%             |


**Insight**  
The **Computers category alone accounted for over half of the total company revenue decline**, making it the primary driver of the 2023 downturn.

---

## 3. Subcategory Drill-Down: Computers

Three subcategories(Desktops, Laptops, and Projectors & Screens) represent **over 80% of Computers revenue** and explain most of the decline:

| Subcategory           | Revenue 2022 | Revenue 2023 | YoY Revenue | % of Category Impact |
|-----------------------|--------------|--------------|-------------|----------------------|
| Desktops             | 7.51M        | 3.83M        | -49.0%      | **59.3%**            |
| Laptops              | 3.58M        | 2.63M        | -26.6%      | 15.3%                |
| Projectors & Screens | 3.83M        | 3.00M        | -21.7%      | 13.3%                |
| Others               | 3.92M        | 3.01M        | -22.7%      | 12.1%                |

**Interpretation**

- Desktops alone contributed **over 50% of the Computers category decline**

This pattern indicates a **structural contraction**, not a temporary promotional effect.

<details>
<summary>🔍 Full subcategory breakdown (reference)</summary>

(Full tables retained for documentation and self-review)

</details>

---

## 4. Customer Dynamics: New vs Returning

### Active Customers
![New vs Returning customers](images/New%20vs%20Returning%20Customers.jpg)

| Year | New Customers | Returning Customers |
|------|--------------|--------------------|
| 2022 | 9,010 | 7,378 |
| 2023 | 5,890 | 7,856 |

**Key insight**
- **New customers declined ~35% YoY**
- **Returning customers increased ~6% YoY**

➡️ Revenue decline was driven by **acquisition weakness, not retention failure**

---

## 5. Customer Spending Behavior

### Revenue per Customer

| Year | Revenue / Customer |
|------|-------------------|
| 2022 | ~2,738 |
| 2023 | ~2,409 |
| YoY | **-12%** |

### Purchase Frequency (Orders per Customer)

| Year | Orders / Customer |
|------|------------------|
| 2022 | 1.15 |
| 2023 | 1.13 |

Purchase frequency remained **largely stable**, confirming that customers did not reduce how often they bought.

---

## 6. Revenue per Order (AOV)

Since frequency remained stable while revenue per customer declined, the primary driver was **lower revenue per order (AOV)**.

This pattern was observed across:
- New customers
- Returning customers
- Major product categories (notably Computers & Cell phones)

➡️ Indicates **broad pricing or product mix pressure**, not segment-specific churn.

<details>
<summary>📊 Orders & AOV by category (full table)</summary>

(Complete yearly orders and AOV by category retained for reference)

</details>

---

## Final Conclusion

The 2023 revenue decline was driven by **two reinforcing factors**:

1. **A sharp drop in new customer acquisition**
2. **A decline in revenue per order (AOV)** while purchase frequency remained stable

The decline was **concentrated in high-ticket categories**, especially Computers, and reflected **broad market and consumer behavior shifts** rather than isolated operational issues.

---

## Business Implications
- Growth recovery requires **rebuilding new customer acquisition**
- Retention alone is insufficient, as existing customers are spending less per order
- Pricing strategy and product mix should be reviewed, particularly for high-value categories

---

## Skills Demonstrated
- SQL aggregation and window functions
- Revenue decomposition (volume vs AOV)
- Customer segmentation (new vs returning)
- Category and subcategory diagnostics
- Business-first analytical storytelling

---

## Notes
- 2024 data excluded from conclusions due to incompleteness
- Analysis avoids unnecessary over-segmentation to maintain executive relevance
