# Portfolio case study datasets and SQL
This material was developed with AI assistance as independent learning demonstrations for review and reproduction. It does not represent employer work, live deployments, or completed customer interviews.

## Reproduce
Run Python 3.10+ `python rebuild.py` in this folder. It regenerates all four CSVs, the SQLite database and results.json with seed 172; no third-party packages needed. If you prefer, open portfolio.sqlite in DB Browser for SQLite, DBeaver or the sqlite3 CLI and run analysis.sql section by section. 
- customers: one row per simulated account; segment, first month, acquisition channel.
- monthly_subscriptions: one row per account and month from signup to year end; MRR in USD, active flag, adoption flag (zero after cancellation).
- tickets: one row per simulated ticket; four stage duration fields in elapsed hours, plus rework and priority.
- financials: FY2024–FY2026 Costco revenue, operating income, income, operating cash flow, capex in USD millions except diluted EPS. Sourced from FY2026 Annual Report, consolidated income statements and cash flows (pp. 38 and 42): https://www.sec.gov/Archives/edgar/data/909832/000090983226000178/costannualreport2026flat.pdf 
- results.json: actual SQLite results used by dashboard.
- product-brief.md / operations-brief.md / investment-brief.md: methods, hypotheses and decisions.

## Query concepts
MRR bridge: LAG compares each customer's current month to the prior month. SUM/CASE categorize new, expansion, contraction and churn. The script asserts all 12 MRR identities reconcile. NRR excludes new business. No reactivations in simulation.
Segment churn = cancelled customer-months / active prior customer-months; not annual customer churn.
Cohorts: retention at three months only for cohorts with complete follow-up (through September).
Feature analysis: previous-month adoption vs next-month churn; descriptive association, built-in simulation assumption, not proof of causal effect.
Operations: group tickets by category; aggregate elapsed stages; define SLA as <=24 elapsed hours.
Financial: LAG for YoY revenue growth; operating profit/revenue; operating cash flow minus capex is illustrative cash-after-capex, not unlevered FCFF.

## Limitations
Simulation encodes different churn and workflow assumptions; finding them demonstrates analysis mechanics, not discovery about a real company. Product research, Kano weights, scoring, pilot outcomes and finance scenarios are explicitly assumptions/proposals. Actual financial data does not imply advice or target prices.
- interview-walkthrough.md: explanation of each project, limitations, techniques, interview practice, and role-specification sources.
