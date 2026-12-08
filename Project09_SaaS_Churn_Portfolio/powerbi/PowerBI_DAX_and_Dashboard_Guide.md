# Stage 11 & 12: Power BI Data Model, DAX Measures & Dashboard Design

## 1. Power Query Data Import & Cleaning (Stage 11)
1. Open Power BI Desktop -> **Get Data -> Text/CSV** and import:
   - `data/cleaned/accounts_cleaned.csv`
   - `data/cleaned/subscriptions_cleaned.csv`
   - `data/cleaned/churn_events_cleaned.csv`
2. Open **Transform Data (Power Query Editor)** to verify data types:
   - Dates (`signup_date`, `start_date`, `end_date`, `churn_date`) -> `Date`
   - Financials (`mrr_amount`, `arr_amount`, `refund_amount_usd`) -> `Decimal Number / Currency`
   - Flags (`churn_flag`, `is_trial`, `upgrade_flag`, `downgrade_flag`) -> `True/False`
3. Click **Close & Apply**.

## 2. Star-Schema Relationships (Model View)
- `subscriptions_cleaned[account_id]` (Many `*`) ---> `accounts_cleaned[account_id]` (One `1`), Single cross-filter direction.
- `churn_events_cleaned[account_id]` (Many `*`) ---> `accounts_cleaned[account_id]` (One `1`), Single cross-filter direction.

## 3. DAX Measures (Stage 11)
```dax
Total Accounts = COUNTROWS('accounts_cleaned')

Active Accounts = 
CALCULATE(
    COUNTROWS('accounts_cleaned'),
    'accounts_cleaned'[churn_flag] = FALSE()
)

Churned Accounts = 
CALCULATE(
    COUNTROWS('accounts_cleaned'),
    'accounts_cleaned'[churn_flag] = TRUE()
)

Churn % = DIVIDE([Churned Accounts], [Total Accounts], 0)

MRR = SUM('subscriptions_cleaned'[mrr_amount])

ARR = SUM('subscriptions_cleaned'[arr_amount])
```

## 4. Dashboard Layout (Stage 12)
- **Top KPI Cards:** `MRR` ($11.34M), `Active Accounts` (390), `Churned Accounts` (110), `Churn %` (22.00%).
- **Interactive Slicers:** `plan_tier` (Basic, Pro, Enterprise), `country`, `referral_source`.
- **Visuals:**
  1. Monthly MRR Growth Trend (Line Chart)
  2. Churn Events by Reason Code (Clustered Bar Chart)
  3. Churn Rate % by Industry & Plan Tier (Matrix with Conditional Formatting)
  4. Retention Offer Priority Table (Account ID, Plan Tier, Tenure Band, Churn Reason)
