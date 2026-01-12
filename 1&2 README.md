# Contoso Revenue Decline Diagnostic Analysis (SQL)

## Business Context
This project analyzes Contoso’s retail revenue performance using transactional sales data from **2015 to April 2024** (data available until **20 April 2024**).

The objective is to diagnose the **2023 revenue decline** by answering four key business questions:

1. **What happened to revenue?**
2. **Which categories and products drove the decline?**
3. **Was the decline driven by customer loss or behavior change?**
4. **Was the issue demand-related or pricing / AOV-related?**

The analysis is conducted entirely in SQL and structured as a **top-down business diagnostic**, moving from revenue trends to category drivers and finally to customer behavior.

---

## Data Overview
- Granularity: transactional sales data
- Revenue definition:  
  `quantity × netprice × exchangerate`
- Customer identifier: `customerkey`
- Order identifier: `orderkey`
- 2024 data is **partial** and excluded from conclusions

---

## 1. Overall Revenue Trend

- Strong and consistent growth from **2015–2019**
- Sharp decline in **2020** due to COVID-19
- Recovery phase in **2021–2022**
- **Significant revenue decline in 2023**

Monthly revenue shows high volatility due to promotions and seasonality.  
Therefore, the analysis emphasizes **rolling trends and YoY comparisons** rather than isolated monthly movements.

![Monthly Revenue](images/Monthly%20revenue.jpg)

### 12-Month Rolling Revenue
![12-Month Rolling Revenue](images/12-month%20rolling%20revenue.jpg)

---

## 2. Category-Level YoY Analysis (2022 → 2023)

### Computers — Primary Driver
- Revenue declined by **34.8% YoY**
- Represented ~**35% of total revenue in 2023**
- Accounted for **over 50% of total company revenue decline**

This made Computers the **single most important contributor** to the overall downturn.

---

### Subcategory Drill-Down: Computers

Three subcategories contributed over **80% of Computers revenue** and drove most of the decline:

| Subcategory | YoY Revenue | YoY Order Volume | YoY AOV |
|------------|------------|-----------------|--------|
| Desktops | -49.0% | -34.4% | -22.3% |
| Laptops | -26.6% | -13.3% | -15.3% |
| Projectors & Screens | -21.7% | -9.9% | -13.1% |

**Interpretation**
- Order volume declined materially → demand contraction
- AOV also declined → pricing pressure / product mix shift
- Indicates a **structural slowdown**, not a temporary fluctuation

Desktops alone contributed **over 50% of the Computers revenue decline**.

---

### Cell Phones
- Revenue declined by **26.1% YoY**
- Driven by:
  - ~**18% drop in order volume**
  - ~**13% decline in AOV**

This indicates weaker consumer demand combined with pricing pressure in core smartphone products.

---

### TV and Video
- Revenue declined by **24.1% YoY**
- Order volume declined
- **AOV increased**

This suggests demand contraction rather than aggressive discounting.

---

## 3. Customer Analysis: Who Drove the Decline?

### New vs Returning Customers
Customers were segmented based on first purchase year:
- **New customers**: first purchase in the given year
- **Returning customers**: first purchase in a prior year

Between **2022 and 2023**:
- **New customers declined ~35% YoY**
- **Returning customers increased ~6% YoY**

This indicates that **retention was not the primary issue**.  
The revenue decline was largely driven by **reduced customer acquisition**.

![New vs Returning customers](images/New%20vs%20Returning%20Customers.jpg)

---

## 4. Customer Value Decomposition

### Revenue per Customer
| Year | Revenue per Customer |
|------|---------------------|
| 2022 | ~2,738 |
| 2023 | ~2,409 |
| YoY Change | **-12%** |

Revenue declined not only due to fewer customers, but also due to **lower spend per customer**.

---

### Purchase Frequency (Orders per Customer)
| Year | Orders per Customer |
|------|--------------------|
| 2022 | ~1.15 |
| 2023 | ~1.13 |

Purchase frequency remained **largely stable**, indicating customers continued to buy at similar rates.

---

### Revenue per Order (AOV)
Given stable purchase frequency and declining revenue per customer, the primary driver was a **decline in revenue per order (AOV)**.

This AOV decline was observed across:
- **New customers**
- **Returning customers**

This consistency indicates **system-wide pricing or product mix pressure**, rather than segment-specific churn.

---

## 5. Linking Category and Customer Insights

Subcategory-level AOV analysis confirms that:
- High-ticket Computer subcategories (Desktops, Laptops) experienced broad AOV declines
- TV & Video showed rising AOV despite revenue decline

This confirms that the overall AOV decline was driven by a **shift away from premium products**, not uniform discounting across the business.

---

## Final Conclusion

The 2023 revenue decline was driven by **two reinforcing factors**:

1. A **sharp drop in new customer acquisition**
2. A **broad-based decline in AOV**, while purchase frequency remained stable

Category analysis shows that the impact was concentrated in **high-ticket categories**, particularly Computers, indicating a **structural demand slowdown** rather than short-term execution issues.

---

## Business Implications
- Revenue recovery requires **improving new customer acquisition**
- Retention alone is insufficient, as existing customers are spending less per order
- Pricing strategy and product mix should be reviewed, especially in high-ticket categories

---

## Skills Demonstrated
- Advanced SQL aggregations and window functions
- Revenue decomposition (volume vs AOV)
- Category and subcategory diagnostics
- Customer segmentation (new vs returning)
- Business-focused analytical storytelling
- Insight prioritization and scoping
