-- Portfolio SQL | SQLite 3
-- Run: sqlite3 portfolio.sqlite < analysis.sql
-- Sources: simulated subscription and ticket tables; financials from Costco FY2026 annual report.
-- QUERY: mrr_bridge
WITH ledger AS (
 SELECT customer_id, month, mrr,
        LAG(mrr,1,0) OVER(PARTITION BY customer_id ORDER BY month) AS prior_mrr
 FROM monthly_subscriptions
)
SELECT month, SUM(prior_mrr) AS opening_mrr, SUM(mrr) AS closing_mrr,
 SUM(CASE WHEN prior_mrr=0 AND mrr>0 THEN mrr ELSE 0 END) AS new_mrr,
 SUM(CASE WHEN prior_mrr>0 AND mrr>prior_mrr THEN mrr-prior_mrr ELSE 0 END) AS expansion,
 SUM(CASE WHEN mrr>0 AND mrr<prior_mrr THEN prior_mrr-mrr ELSE 0 END) AS contraction,
 SUM(CASE WHEN prior_mrr>0 AND mrr=0 THEN prior_mrr ELSE 0 END) AS churn_mrr,
 ROUND(100.0*SUM(CASE WHEN prior_mrr>0 THEN mrr ELSE 0 END)/NULLIF(SUM(prior_mrr),0),1) AS nrr_pct,
 SUM(CASE WHEN mrr>0 THEN 1 ELSE 0 END) AS active_accounts
FROM ledger GROUP BY month ORDER BY month;
-- QUERY: segment_health
WITH ledger AS (
 SELECT s.*, c.segment, LAG(s.mrr,1,0) OVER(PARTITION BY s.customer_id ORDER BY s.month) AS prior_mrr
 FROM monthly_subscriptions s JOIN customers c USING(customer_id)
)
SELECT segment, SUM(CASE WHEN month='2025-12' THEN mrr ELSE 0 END) AS december_mrr,
 SUM(CASE WHEN month='2025-12' AND mrr>0 THEN 1 ELSE 0 END) AS december_accounts,
 SUM(CASE WHEN prior_mrr>0 AND mrr=0 THEN 1 ELSE 0 END) AS churn_events,
 SUM(CASE WHEN prior_mrr>0 THEN 1 ELSE 0 END) AS account_months_at_risk,
 ROUND(100.0*SUM(CASE WHEN prior_mrr>0 AND mrr=0 THEN 1 ELSE 0 END)/NULLIF(SUM(CASE WHEN prior_mrr>0 THEN 1 ELSE 0 END),0),2) AS monthly_churn_pct
FROM ledger GROUP BY segment ORDER BY monthly_churn_pct DESC;
-- QUERY: cohort_retention
WITH aged AS (
 SELECT c.signup_month, s.active,
 CAST(substr(s.month,6,2) AS INTEGER)-CAST(substr(c.signup_month,6,2) AS INTEGER) AS tenure
 FROM customers c JOIN monthly_subscriptions s USING(customer_id)
)
SELECT signup_month, COUNT(*) AS starting_accounts,
 -- Use a separate cohort size denominator among accounts observed at month 3.
 SUM(active) AS retained_accounts, ROUND(100.0*AVG(active),1) AS retention_pct
FROM aged WHERE tenure=3 GROUP BY signup_month ORDER BY signup_month;
-- QUERY: feature_association
WITH ledger AS (
 SELECT customer_id,month,mrr,LAG(mrr,1,0) OVER w AS prior_mrr,
 LAG(adopted,1,0) OVER w AS prior_adopted
 FROM monthly_subscriptions
 WINDOW w AS(PARTITION BY customer_id ORDER BY month)
)
SELECT prior_adopted, COUNT(*) AS at_risk_months,
 SUM(CASE WHEN mrr=0 THEN 1 ELSE 0 END) AS churn_events,
 ROUND(100.0*AVG(CASE WHEN mrr=0 THEN 1.0 ELSE 0.0 END),2) AS churn_pct
FROM ledger WHERE prior_mrr>0 GROUP BY prior_adopted;
-- QUERY: ticket_categories
WITH cycle AS (
 SELECT *, intake_hours+review_hours+approval_hours+resolution_hours AS cycle_hours FROM tickets
)
SELECT category, COUNT(*) AS tickets, ROUND(AVG(cycle_hours),1) AS avg_cycle_hours,
 ROUND(AVG(approval_hours),1) AS avg_approval_hours,
 ROUND(100.0*AVG(reworked),1) AS rework_pct,
 ROUND(100.0*AVG(CASE WHEN cycle_hours<=24 THEN 1.0 ELSE 0.0 END),1) AS within_24h_pct
FROM cycle GROUP BY category ORDER BY avg_cycle_hours DESC;
-- QUERY: ticket_baseline
WITH cycle AS (SELECT *,intake_hours+review_hours+approval_hours+resolution_hours AS cycle_hours FROM tickets)
SELECT COUNT(*) AS tickets,ROUND(AVG(cycle_hours),2) AS avg_cycle,
 ROUND(AVG(intake_hours),2) AS intake,ROUND(AVG(review_hours),2) AS review,
 ROUND(AVG(approval_hours),2) AS approval,ROUND(AVG(resolution_hours),2) AS resolution,
 ROUND(100.0*AVG(CASE WHEN cycle_hours<=24 THEN 1.0 ELSE 0 END),1) AS within_sla,
 ROUND(100.0*AVG(reworked),1) AS rework_pct FROM cycle;
-- QUERY: finance
SELECT fiscal_year,revenue_m,operating_income_m,net_income_m,operating_cashflow_m,capex_m,
 operating_cashflow_m-capex_m AS cash_after_capex_m,
 ROUND(100.0*operating_income_m/revenue_m,2) AS operating_margin_pct,
 ROUND(100.0*(revenue_m/LAG(revenue_m) OVER(ORDER BY fiscal_year)-1),2) AS revenue_growth_pct,
 diluted_eps
FROM financials ORDER BY fiscal_year;
