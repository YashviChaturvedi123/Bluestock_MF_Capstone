# Data Dictionary

## 01_fund_master.csv

| Column | Data Type | Description |
|----------|----------|----------|
| amfi_code | INTEGER | Unique AMFI scheme identifier |
| scheme_name | TEXT | Mutual fund scheme name |
| fund_house | TEXT | AMC name |
| category | TEXT | Scheme category |
| sub_category | TEXT | Scheme sub-category |
| risk_grade | TEXT | Risk classification |

Source: AMFI Fund Master

---

## 02_nav_history.csv

| Column | Data Type | Description |
|----------|----------|----------|
| amfi_code | INTEGER | AMFI scheme code |
| date | DATE | NAV date |
| nav | REAL | Net Asset Value |

Source: MFAPI / AMFI

---

## 07_scheme_performance.csv

| Column | Data Type | Description |
|----------|----------|----------|
| amfi_code | INTEGER | Scheme code |
| return_1yr_pct | REAL | 1 year return |
| return_3yr_pct | REAL | 3 year return |
| return_5yr_pct | REAL | 5 year return |
| expense_ratio_pct | REAL | Expense ratio percentage |
| risk_grade | TEXT | Risk category |

Source: Performance Dataset

---

## 08_investor_transactions.csv

| Column | Data Type | Description |
|----------|----------|----------|
| investor_id | INTEGER | Investor identifier |
| transaction_date | DATE | Transaction date |
| amfi_code | INTEGER | Scheme code |
| transaction_type | TEXT | SIP, Lumpsum or Redemption |
| amount_inr | REAL | Transaction amount |
| state | TEXT | Investor state |
| city | TEXT | Investor city |
| kyc_status | TEXT | KYC verification status |

Source: Investor Transactions Dataset

---

## fact_nav

Stores historical NAV records.

## fact_transactions

Stores investor transaction records.

## fact_performance

Stores fund performance metrics.

## dim_fund

Fund dimension table.

## dim_date

Date dimension table.

## fact_aum

Assets under management fact table.