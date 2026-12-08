# Stage 0 — Dataset Preparation & Intentional Quality Issues (`data/README.md`)

## 1. Dataset Source
- **Project:** Project 9 — SaaS Subscriptions and Customer Churn
- **Kaggle Dataset:** SaaS Subscription & Churn Analytics Dataset (`rivalytics/saas-subscription-and-churn-analytics-dataset`)
- **Author:** River @ Rivalytics
- **Original Files (`data/original/`):** Untouched archive files (`ravenstack_accounts.csv`, `ravenstack_subscriptions.csv`, `ravenstack_churn_events.csv`, `ravenstack_feature_usage.csv`, `ravenstack_support_tickets.csv`, `README.md`).

## 2. Prepared Tables (`data/raw/`)
All three required tables (`accounts`, `subscriptions`, `churn_events`) are under 20,000 rows, so full tables were retained and saved both as individual CSV files and as a 3-sheet Excel workbook (`Project09_Stage0_Raw_Dataset.xlsx`):
- `accounts.csv`: 510 rows (500 unique + 10 intentional duplicates)
- `subscriptions.csv`: 5,050 rows (5,000 unique + 50 intentional duplicates)
- `churn_events.csv`: 600 rows

## 3. Intentional Data Quality Problems Added (for Stage 8 Cleaning)
1. **Null fields (real + created):**
   - Natural nulls preserved: `subscriptions.end_date` (4,514 nulls for active plans) and `churn_events.feedback_text` (148 nulls).
   - Created nulls (~3% blanked): 15 rows in `accounts.referral_source` and 150 rows in `subscriptions.billing_frequency` were set to empty/`NaN`.
2. **Inconsistent plan names (`plan_tier` — created):**
   - ~25% of `accounts.plan_tier` (125 rows) and ~20% of `subscriptions.plan_tier` (1,000 rows) were rewritten using inconsistent casing and variants (`basic`, `BASIC`, `Basic Plan`, `pro`, `PRO`, `Pro `, `enterprise`, `ENTERPRISE`, `Ent.`).
3. **Mixed date formats (created):**
   - ~30% of dates in `accounts.signup_date` (150 rows), `subscriptions.start_date` (1,500 rows), and `churn_events.churn_date` (180 rows) were converted from ISO `YYYY-MM-DD` to `DD/MM/YYYY`.
4. **Duplicated rows (created):**
   - Added 2% duplicate rows (10 rows) to `accounts.csv` and 1% duplicate rows (50 rows) to `subscriptions.csv`.
