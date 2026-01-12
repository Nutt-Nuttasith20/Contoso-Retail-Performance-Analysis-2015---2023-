# Contoso Retail Performance Analysis (2015 - 2023)
## Strategic Deep Dive: Solving the 2023 Revenue Decline

### 1. Executive Summary
After a record-breaking recovery in 2022 (+110% YoY), Contoso Retail experienced a sharp **26.2% revenue contraction** in 2023. This project identifies the root causes of this decline, moving from high-level trends to granular product-level price erosion.

**The "So What":** The decline was driven by a **"Desktop Crisis"** where aggressive price drops (AUP -18%) and a failure to acquire new customers (-35%) outweighed the loyalty of our existing customer base.

---

### 2. Business Situation & Problem Statement
Contoso enjoyed steady growth until the 2020 COVID-19 pandemic (-65%). The business successfully pivoted, leading to a massive peak in 2022. However, the 2023 drop raised a critical question: **Is this a market-wide exit of customers, or an internal operational failure?**

**Key Objectives:**
* Identify the **Main Drivers** (Category & Subcategory) of the revenue loss.
* Analyze **Customer Health** (Acquisition vs. Retention).
* Diagnose **Purchase Behavior** (AOV, Frequency, and Price Erosion).

---

### 3. Data Overview & Definitions
To ensure analytical accuracy, the following definitions and constraints were applied:

* **Source:** Transaction-level sales data from the Contoso Retail database.
* **Revenue Calculation:** `Quantity × NetPrice × ExchangeRate`
* **Customer Segmentation:**
  * **New Customers:** Customers whose first-ever purchase occurs in the current analysis year.
  * **Returning Customers:** Customers who purchased in at least one prior year.

* **Note on Timeframe:** **2024 data is partial** and has been excluded from year-over-year conclusions to avoid seasonal bias.

---

### 4. Data Insights & Root Cause Analysis

#### Phase 1: Where is the leak? (The "What")
Revenue did not drop equally across the board. The **Computer Category** was the primary detractor, contributing to 50% of the total company decline.
* **The Hero-turned-Hinderance:** Within Computers, the **Desktops** subcategory saw a **49% YoY revenue collapse**.

> !["Revenue Change from 2022 to 2023 by Category"](/images/Revenue%20Change%20from%202022%20to%202023%20by%20Category.jpg)


#### Phase 2: Who stopped buying? (The "Who")
We analyzed whether we were losing our loyal fans or failing to find new ones.
* **Retention is Healthy:** Returning customers actually **increased** from 7,378 to 7,856.
* **Acquisition is the Problem:** New customer acquisition **crashed by 35%**.

> !["New vs Returning Customers"](/images/New%20vs%20Returning%20Customers.jpg)

#### Phase 3: How did behavior change? (The "How")
Why did the customers spend less per order? 

* **The Company Level View:** At first glance, purchase behavior seemed stable. Overall purchase frequency (1.15 → 1.13) and Units per Order (3.57 → 3.37) showed only minor changes that cannot explain the 26% revenue drop.
  
* **The Deep Dive (Price Erosion):** However, when zooming into our main driver—**Desktops**—we found the "Smoking Gun." While quantity per order remained consistent, the **Average Unit Price (AUP) collapsed from $571 to $470 (-17.7%)**.

**Conclusion:** The decline wasn't caused by customers buying fewer things; it was caused by **Price Erosion**. We are selling similar volumes, but at much lower prices, leading to a **10.1% drop in total Average Order Value (AOV).**

> !["AUP vs Units per Order (Desktops)"](/images/AUP%20vs%20Units%20per%20Order%20(Desktops).jpg)


---

### 5. Summary Table
| Metric | 2022 | 2023 | % Change |
| :--- | :--- | :--- | :--- |
| Total Revenue | $44.9M | $33.1M | -26.2% |
| New Customers | 9,010 | 5,890 | -34.6% |
| Desktop AUP | $571 | $470 | -17.7% |
| Units per Order | 3.3 | 3.3 | 0% |

---

### 6. Recommendations
1. **Stop Heavy Discounting:** The drop in price (AUP) didn't help bring in more customers. We should stabilize Desktop prices to protect margins.
2. **Focus on New Acquisition:** Since retention is solid, marketing efforts should focus on attracting first-time buyers rather than discounting for existing ones.
3. **Smart Bundling:** Since customers buy 3 items per order, bundle Desktops with high-margin accessories to drive the AOV back up.

---

### 7. How I Processed the Data
* **Extraction & Aggregation (SQL):** Used SQL to join multiple tables (Sales, Products, Customers, and Channels). I wrote queries to aggregate data by Year, Category, and Subcategory to calculate core metrics.
* **Insight Discovery (SQL):** Performed deep-dive queries to segment New vs. Returning customers and calculated AUP (Average Unit Price) directly within SQL to identify price erosion.
* **Data Validation:** Verified data integrity using SQL to check for NULL values and ensured no unrealistic data (e.g., negative prices or zero quantities).
* **Visualization (Excel):** Exported the summarized SQL query results into Excel to create clear, executive-level charts and trends.