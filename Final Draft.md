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
  - New customers: first-ever purchase occurs in that year
  - Returning customers: purchased in at least one prior year

- Note: **2024 data is partial** and excluded from conclusions

---

## 1. Overall Revenue Trend

We begin with a high-level view of total revenue over time.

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
To localize the revenue decline, revenue is broken down by category for 2022 vs. 2023.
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
|-------------|---------|------------|
| Computers   | -6.21M  | **~52.8%** |
| Cell phones | -2.12M  | ~18.0%     |
| TV and Video| -1.40M  | ~11.9%     |
| Others      | -2.02M  | ~17.3%     |

*Includes Audio, Games and Toys, Cameras, and Media categories

**Insight:**  
The **Computers category alone accounted for over half of the total company revenue decline**, making it the primary driver of the 2023 downturn.

---

## 3. Subcategory Drill-Down: Computers
Focus deeper analysis on Computers while keeping other categories at a high level.

There are three subcategories(Desktops, Laptops, and Projectors & Screens) represent **over 80% of Computers revenue** and explain most of the decline:

| Subcategory           | Revenue 2022 | Revenue 2023 | YoY Revenue | % of Category Impact |
|-----------------------|--------------|--------------|-------------|----------------------|
| Desktops             | 7.51M        | 3.83M        | -49.0%      | **59.3%**            |
| Laptops              | 3.58M        | 2.63M        | -26.6%      | 15.3%                |
| Projectors & Screens | 3.83M        | 3.00M        | -21.7%      | 13.3%                |
| Others               | 3.92M        | 3.01M        | -22.7%      | 12.1%                |

**Interpretation**
- The revenue decline in Computers was **highly concentrated**, with Desktops alone accounting for **over 50% of the total category decline**.
- The remaining subcategories (Laptops, Projectors & Screens, Others) also declined, but at a **significantly smaller and more evenly distributed scale**.
- This indicates that the category downturn was **not driven by a broad-based collapse**, but by a **sharp contraction in a core, high-revenue sub-segment**.

At this point, the decline is clearly localized within a few high-impact subcategories, particularly Desktops.
However, subcategory-level revenue alone does not explain **why** demand weakened.

To understand the underlying driver, the next step is to determine whether this decline was caused by:
- a loss of customers, or
- changes in purchasing behavior among existing customers.

This leads to an analysis of customer dynamics.


---

## 4. Customer Dynamics: New vs Returning

### Active Customers
![New vs Returning customers](images/New%20vs%20Returning%20Customers.jpg)

| Year | New Customers | Returning Customers |
|------|--------------|--------------------|
| 2022 | 9,010 | 7,378 |
| 2023 | 5,890 | 7,856 |

**Key insight**
- New customers declined ~35% YoY, while returning customers increased ~6% YoY
- This pattern was **consistent across major categories**, indicating that the decline was **systemic rather than category-specific**
- Revenue contraction was therefore driven by **weaker customer acquisition**, not retention failure

***ได้ทำการ drill-down into category-level แล้วพบว่า new vs returning customers ราย category มี %change yoy พอๆกัน (ไม่ได้มีการกระจุกตัว/เพิ่ม หรือลดแค่ตัวไหนเป็นพิเศษ)***

*แต่ถ้าเจาะลึกลงไปใน subcategory(Computers) เจอว่าส่วน New customers(-46.8%) และ Returning customers(-18.1%) ของ "Desktop" ลดลงมากกว่า subcategory อื่นๆใน Computers (subcat อื่น อยู่ที่ -3X%(New) ต้นๆ และ +6-8%(Returning))

---

At this stage, the analysis shows that the revenue decline was driven primarily by a sharp drop in new customer acquisition, while the existing customer base remained stable.

However, customer count alone does not fully explain the magnitude of the revenue contraction.
To understand **why total spending fell**, the next step is to examine whether customer purchasing behavior changed.

Specifically, the analysis focuses on whether customers:
- purchased less frequently, or
- spent less per order.

This leads to a breakdown of customer behavior through revenue per customer, orders per customer, and average order value (AOV).

---

## 5. Customer Spending Behavior

### Revenue per Customer

| Year | Revenue / Customer |
|------|-------------------|
| 2022 | ~2,738 |
| 2023 | ~2,409 |
| YoY | **-12.0%** |

<details>
<summary>📊 Revenue per Customer by Year 
</summary>
<div align="center">

![Revenue per Customer trend](/images/Revenue%20per%20Customer%20trend.jpg)
</div>
</details>

### Purchase Frequency (Orders per Customer)

| Year | Orders / Customer |
|------|------------------|
| 2022 | 1.15 |
| 2023 | 1.13 |

<details>
<summary>📊 Revenue per Customer by Year 
</summary>
<div align="center">

![Orders per Customer trend](/images/Orders%20per%20Customer%20trend.jpg)
</div>
</details>  <br>

Purchase frequency remained **largely stable**, confirming that customers did not reduce how often they bought.

---

## 6. Revenue per Order (AOV)

Since frequency remained stable while revenue per customer declined, the primary driver was **lower revenue per order (AOV)**.

### Yearly AOV
| Year | Revenue / Order |
|------|-------------------|
| 2022 | ~2,374 |
| 2023 | ~2,136 |
| YoY | **-10.1%** |

<details>
<summary>📊 Revenue per Customer by Year
</summary>
<div align="center"> 

![Revenue per Order trend](/images/Revenue%20per%20Order%20(AOV)%20trend.jpg)
</div>
</details> <br>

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
