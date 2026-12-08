-- ============================================================================
-- Project 9: SaaS Subscriptions and Customer Churn — SQLite Scripts (Stages 4–5)
-- ============================================================================

PRAGMA foreign_keys = ON;

-- 1. SCHEMA DEFINITION (Primary & Foreign Keys)
CREATE TABLE accounts (
    account_id TEXT PRIMARY KEY,
    account_name TEXT,
    industry TEXT,
    country TEXT,
    signup_date TEXT,
    referral_source TEXT,
    plan_tier TEXT,
    seats INTEGER,
    is_trial INTEGER,
    churn_flag INTEGER
);

CREATE TABLE subscriptions (
    subscription_id TEXT PRIMARY KEY,
    account_id TEXT NOT NULL,
    start_date TEXT,
    end_date TEXT,
    plan_tier TEXT,
    seats INTEGER,
    mrr_amount REAL,
    arr_amount REAL,
    is_trial INTEGER,
    upgrade_flag INTEGER,
    downgrade_flag INTEGER,
    churn_flag INTEGER,
    billing_frequency TEXT,
    auto_renew_flag INTEGER,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

CREATE TABLE churn_events (
    churn_event_id TEXT PRIMARY KEY,
    account_id TEXT NOT NULL,
    churn_date TEXT,
    reason_code TEXT,
    refund_amount_usd REAL,
    preceding_upgrade_flag INTEGER,
    preceding_downgrade_flag INTEGER,
    is_reactivation INTEGER,
    feedback_text TEXT,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

-- ============================================================================
-- STAGE 4: SQL BASICS (SELECT, WHERE, ORDER BY, LIMIT)
-- ============================================================================

-- Query 4.1: Accounts with more than 50 seats
SELECT account_id, account_name, industry, country, plan_tier, seats
FROM accounts
WHERE seats > 50
ORDER BY seats DESC;

-- Query 4.2: Trial accounts
SELECT account_id, account_name, industry, country, signup_date, plan_tier, seats
FROM accounts
WHERE is_trial = 1
ORDER BY signup_date DESC;

-- Query 4.3: Top 10 subscriptions with the highest MRR
SELECT subscription_id, account_id, plan_tier, seats, mrr_amount, billing_frequency
FROM subscriptions
ORDER BY mrr_amount DESC
LIMIT 10;

-- ============================================================================
-- STAGE 5: ANALYTICAL SQL (COUNT, SUM, AVG, GROUP BY, HAVING, JOIN, strftime)
-- ============================================================================

-- Query 5.1: Monthly MRR per plan tier
SELECT strftime('%Y-%m', s.start_date) AS start_month,
       s.plan_tier,
       COUNT(s.subscription_id) AS subscription_count,
       ROUND(SUM(s.mrr_amount), 2) AS total_mrr_usd,
       ROUND(AVG(s.mrr_amount), 2) AS avg_mrr_usd
FROM subscriptions s
JOIN accounts a ON s.account_id = a.account_id
GROUP BY start_month, s.plan_tier
ORDER BY start_month, total_mrr_usd DESC;

-- Query 5.2: Countries with churn rate above 20% (HAVING)
SELECT a.country,
       COUNT(a.account_id) AS total_accounts,
       SUM(a.churn_flag) AS churned_accounts,
       ROUND(100.0 * SUM(a.churn_flag) / COUNT(a.account_id), 2) AS churn_rate_pct
FROM accounts a
GROUP BY a.country
HAVING churn_rate_pct > 20.0
ORDER BY churn_rate_pct DESC;

-- Query 5.3: Churn events by reason per month
SELECT strftime('%Y-%m', c.churn_date) AS churn_month,
       c.reason_code,
       COUNT(c.churn_event_id) AS churn_events_count,
       ROUND(SUM(c.refund_amount_usd), 2) AS total_refund_usd
FROM churn_events c
JOIN accounts a ON c.account_id = a.account_id
GROUP BY churn_month, c.reason_code
ORDER BY churn_month, churn_events_count DESC;


-- ============================================================================
-- STAGE 13: Integrated Analytical Workflow — Which plan tier loses customers fastest?
-- ============================================================================
SELECT 
    a.plan_tier,
    COUNT(DISTINCT a.account_id) AS total_accounts,
    SUM(CASE WHEN a.churn_flag = 1 THEN 1 ELSE 0 END) AS churned_accounts,
    ROUND(AVG(CASE WHEN a.churn_flag = 1 THEN 100.0 ELSE 0 END), 2) AS churn_rate_pct,
    ROUND(AVG(CASE WHEN a.churn_flag = 1 AND c.churn_date IS NOT NULL 
              THEN julianday(c.churn_date) - julianday(a.signup_date) END), 1) AS avg_days_to_churn
FROM accounts a
LEFT JOIN (
    SELECT account_id, MAX(churn_date) AS churn_date
    FROM churn_events
    GROUP BY account_id
) c ON a.account_id = c.account_id
GROUP BY a.plan_tier
ORDER BY churn_rate_pct DESC, avg_days_to_churn ASC;

-- ============================================================================
-- STAGE 14: Final Mini-Project — Targeted Retention Offers by Plan & Churn Reason
-- ============================================================================
SELECT 
    a.plan_tier,
    c.reason_code,
    COUNT(c.churn_event_id) AS churn_events,
    ROUND(AVG(c.refund_amount_usd), 2) AS avg_refund_usd,
    SUM(CASE WHEN c.preceding_upgrade_flag = 1 THEN 1 ELSE 0 END) AS after_upgrade_count,
    SUM(CASE WHEN c.preceding_downgrade_flag = 1 THEN 1 ELSE 0 END) AS after_downgrade_count
FROM churn_events c
JOIN accounts a ON c.account_id = a.account_id
GROUP BY a.plan_tier, c.reason_code
ORDER BY a.plan_tier, churn_events DESC;
