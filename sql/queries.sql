SELECT amfi_code, MAX(aum_crore) AS aum
FROM fact_performance
GROUP BY amfi_code
ORDER BY aum DESC
LIMIT 5;

SELECT strftime('%Y-%m', date) AS month,
AVG(nav) AS avg_nav
FROM fact_nav
GROUP BY month
ORDER BY month;

SELECT strftime('%Y', transaction_date) AS year,
SUM(amount_inr) AS sip_amount
FROM fact_transactions
WHERE transaction_type='SIP'
GROUP BY year
ORDER BY year;

SELECT state,
COUNT(*) AS total_transactions
FROM fact_transactions
GROUP BY state
ORDER BY total_transactions DESC;

SELECT amfi_code,
expense_ratio_pct
FROM fact_performance
WHERE expense_ratio_pct < 1;

SELECT transaction_type,
SUM(amount_inr) AS total_amount
FROM fact_transactions
GROUP BY transaction_type;

SELECT amfi_code,
AVG(nav) AS avg_nav
FROM fact_nav
GROUP BY amfi_code
ORDER BY avg_nav DESC
LIMIT 10;

SELECT risk_grade,
COUNT(*) AS total_funds
FROM fact_performance
GROUP BY risk_grade;

SELECT city,
SUM(amount_inr) AS investment
FROM fact_transactions
GROUP BY city
ORDER BY investment DESC
LIMIT 10;

SELECT amfi_code,
return_5yr_pct
FROM fact_performance
ORDER BY return_5yr_pct DESC
LIMIT 5;