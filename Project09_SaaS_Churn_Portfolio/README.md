# Project 9: End-to-End SaaS Subscriptions & Customer Churn Analytics (Stages 0–14)

Comprehensive multi-tool Data Analytics portfolio project analyzing subscription revenue (**$11.34M MRR**), customer acquisition channels, churn velocity, and targeted retention offers across **500 SaaS accounts**, **5,000 subscriptions**, and **600 churn events**.

---

## 1. Data Flow & Repository Architecture (All Tools Connected)

```text
[Stage 0-3: Excel/Sheets] ---> [Stage 4-5 & 13: SQL] ---> [Stage 6-9 & 13: Python] ---> [Stage 10: R/Plotly] ---> [Stage 11-12 & 14: Power BI / Looker]
```

```text
Project09_SaaS_Churn_Portfolio/
├── data/
│   ├── original/          # Untouched Kaggle source CSVs (rivalytics SaaS dataset)
│   ├── raw/               # Stage 0 raw 3-table CSVs & Excel workbook
│   └── cleaned/           # Stage 8 cleaned CSVs, pivot table & data_dictionary.csv
├── excel/
│   ├── Project09_Stage1_GoogleSheets.xlsx          # Stage 1: Formatting, formulas & $ references
│   ├── Project09_Stage2_DataPreparation.xlsx       # Stage 2: Sorting, filtering, Power Query & Pivot
│   ├── Project09_Stage3_Dashboard.xlsx             # Stage 3: Descriptive stats, KPI cards & Data Story
│   ├── Project09_SQL_Results_Excel.xlsx            # Stage 5: Formatted SQL query outputs
│   └── Project09_Stage13_Plan_Churn_Comparison.xlsx# Stage 13: Excel formulas for plan churn velocity
├── sql/
│   ├── saas_churn.db                               # Stage 4: SQLite relational database (PK/FK)
│   ├── queries.sql                                 # Stages 4, 5, 13 & 14 SQL queries
│   └── stage5_*.csv / stage13_*.csv                # Exported analytical SQL tables
├── python/  (also mirrored in notebooks/)
│   └── Project09_Complete_Analysis.ipynb           # Stages 6–9 & 13–14: NumPy, Pandas, Cleaning & EDA
├── r/
│   ├── stage10_visualisation.R                     # Stage 10: tidyverse, dplyr, ggplot2 & plotly script
│   ├── 05_r_churn_by_reason.png                    # Stage 10: Bar chart of churn events by reason
│   └── 06_r_monthly_mrr_line.png                   # Stage 10: Line chart of monthly MRR trend
├── powerbi/
│   ├── PowerBI_DAX_and_Dashboard_Guide.md          # Stages 11–12: Star schema, DAX measures & slicer guide
│   └── PowerBI_Dashboard_Preview.png               # Stage 12: Executive dashboard layout preview
├── visuals/
│   └── 01_monthly_mrr_trend.png ... 04_churn_heatmap_industry_plan.png
└── README.md                                       # Complete documentation, tool comparison & Stage 14 report
```

- **Google Sheets Link (Stage 1):** `[Paste your Google Sheets Share Link here]`
- **Looker Studio / Tableau Public Link (Stage 12):** `[Paste your Public Dashboard URL here]`

---

## 2. Stage-by-Stage Index (Which File Answers Which Question)

| Stage | Tool(s) | Deliverable File | Analytical Question Answered |
| :--- | :--- | :--- | :--- |
| **0–3** | Google Sheets / Excel | `excel/Project09_Stage1..3*.xlsx` | What is the baseline MRR ($11.34M), ARPA ($22,677), and data quality profile? |
| **4–5** | SQLite / SQL | `sql/queries.sql`, `sql/saas_churn.db` | Which countries exceed 20% churn (DE 32%, US 23.4%) and what are the top churn reasons? |
| **6–9** | Python (Pandas/Seaborn) | `python/Project09_Complete_Analysis.ipynb` | How do tenure cohorts (12+ mo spike to 30–34%) and referral channels affect churn? |
| **10** | R (`tidyverse`, `ggplot2`, `plotly`) | `r/stage10_visualisation.R` | Visual distribution of churn reasons (bar) and interactive monthly MRR trajectory (line). |
| **11–12** | Power BI & Looker/Tableau | `powerbi/PowerBI_DAX_and_Dashboard_Guide.md` | Interactive executive KPI monitoring (`MRR`, `Active Accounts`, `Churn %`) with slicers. |
| **13** | Excel + SQL + Python + Power BI | `excel/Project09_Stage13*.xlsx`, `sql/queries.sql` | **Which plan tier loses customers fastest?** (Cross-tool verification & justification). |
| **14** | All Tools Integrated | `README.md` (Section 5) & `python/*.ipynb` | **Which offers should be targeted at accounts likely to leave?** |

---

## 3. Stage 12: BI Tool Comparison (Power BI vs. Looker Studio / Tableau Public)

| Evaluation Criterion | Power BI Desktop | Looker Studio / Tableau Public |
| :--- | :--- | :--- |
| **Data Connection** | Enterprise-grade Power Query engine; connects seamlessly to multi-table CSVs, Excel workbooks, and SQL databases with star-schema modeling. | Looker Studio integrates natively with Google Sheets/BigQuery; Tableau Public connects easily to flat CSV/Excel extracts. |
| **Ease of Use** | Familiar ribbon interface for Excel users; DAX provides deep time-intelligence and custom measure flexibility. | Intuitive drag-and-drop canvas with faster initial setup for straightforward charts and KPI scorecards. |
| **Interactivity** | Superior cross-filtering across all visuals, drill-through pages, and responsive multi-field slicers (`plan_tier`, `country`, `referral_source`). | Supports interactive filter controls and tooltips, though multi-table relational filtering is less flexible than Power BI. |
| **Sharing & Publishing** | Free tier shares `.pbix` files or static exports; live web publishing requires a Power BI Pro/Fabric license. | Generates a **free public web URL** immediately, making it ideal for live portfolio links on GitHub and LinkedIn. |

---

## 4. Stage 13: Integrated Workflow — Which Plan Tier Loses Customers Fastest?

Executed identically across **Power Query $ightarrow$ SQL $ightarrow$ Python/Pandas $ightarrow$ Power BI**:

| Plan Tier | Total Accounts | Churned Accounts | Churn Rate (%) | Avg Days to Churn | Median Days to Churn | Avg Subscription Length |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Enterprise** | 154 | 34 | **22.08%** | 232.1 days | **164.0 days** | **5.16 months** |
| **Basic** | 168 | 37 | **22.02%** | **224.8 days** | 174.0 days | 5.45 months |
| **Pro** | 178 | 39 | 21.91% | 227.2 days | 187.0 days | 5.26 months |

- **Analytical Conclusion:** Overall churn rates are nearly identical across tiers (~22%), with **Enterprise** highest by volume rate (**22.08%**). By speed, **Basic** loses churned accounts fastest on average (**224.8 days**), while **Enterprise** experiences the earliest median churn (**164.0 days**) and shortest subscription cycle (**5.16 months**).
- **Tool Justification:** **Power Query** is best for repeatable schema cleaning; **SQL** excels at fast relational joins and group aggregations; **Python/Pandas** is optimal for statistical distributions (mean vs. median skew); **Power BI** is best for stakeholder self-service exploration.

---

## 5. Stage 14: Final Integrated Mini-Project Report

### A. Problem & Data Source
- **Business Question:** *Which retention offers should be targeted at accounts likely to leave?*
- **Data Source:** Relational SaaS dataset (`accounts`, `subscriptions`, `churn_events`) covering 500 accounts ($11,338,747 MRR) and 600 churn events.

### B. Targeted Retention Offer Matrix

| Target At-Risk Segment | Evidence from Data | Recommended Retention Offer |
| :--- | :--- | :--- |
| **Enterprise & DevTools Accounts** | **37.1%** churn in DevTools Enterprise; **`features`** is the #1 churn reason (114 events; 39 in Enterprise). | **Early-Access Product Beta + Dedicated Solutions Engineer** to close feature gaps before renewal. |
| **9–12 Month Tenure Cohort (All Tiers)** | Churn jumps from ~20% (0–12 mo) to **34.5%** (Basic), **30.0%** (Enterprise), and **29.4%** (Pro) after 12 months. | **15–20% Annual Lock-In Discount** triggered automatically at Month 10. |
| **Pro & Basic Support-Struggling Accounts** | **`support`** (104 events) and **`budget`** (104 events) are top drivers in Pro (43 support) and Basic (37 support). | **Free 1-on-1 Onboarding Audit + 60-Day Priority SLA Upgrade** (or 1-month billing pause for budget cases). |
| **Event-Acquired Customers** | **30.5%** churn rate (vs. **15.3%** for Partner referrals). | **30-Day Quick-Start Milestone Program + 2 Bonus Seats** to accelerate early team adoption. |

### C. 10-Minute Presentation Outline & Reflection
1. **Minutes 1–2 (Context & KPIs):** Portfolio overview (500 accounts, $11.34M MRR, 22.0% overall churn).
2. **Minutes 3–5 (Key Drivers):** Tenure cliff after 12 months, event channel underperformance (30.5% churn), and feature/support gaps.
3. **Minutes 6–8 (Multi-Tool Pipeline & Live Dashboard):** Walkthrough of Excel $ightarrow$ SQL $ightarrow$ Python $ightarrow$ R $ightarrow$ Power BI architecture.
4. **Minutes 9–10 (Action Plan & ROI):** Segmented retention offers targeting high-MRR Enterprise and 10-month tenure cohorts.

- **Reflection:** Combining five analytical ecosystems confirmed that data preparation (Power Query/Pandas) and relational querying (SQL) establish a single source of truth, while statistical scripting (Python/R) and BI dashboards (Power BI/Looker Studio) translate raw metrics into actionable retention decisions.
