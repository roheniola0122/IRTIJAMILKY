# Portfolio interview walkthrough — review and reproduce before using
These four AI-assisted demonstrations map TIM coursework to employer tasks. Do not claim personal authorship or outcomes you cannot defend. Explain your academic knowledge, how AI was used, which decisions you verified, and what you would change. Run the SQL and interact with the prototypes yourself.

## 1. Subscription analytics (Data Analyst / Product Analyst / BI Analyst)
Business question: Why can monthly recurring revenue grow while retention is weak?
- Data: 800 simulated accounts; customer table has stable segment, subscription fact table contains monthly MRR. Primary key is customer + month.
- SQL walkthrough: JOIN adds customer attributes. LAG looks back one month within the same customer. CASE categorizes movement. SUM aggregates at month/segment level. CTEs make logic readable. NULLIF avoids division by zero. A cohort groups accounts by signup month and only compares those with full observation.
- December: $212,757 MRR, 611 active, 97.6% NRR. Existing cohort lost net revenue despite new acquisition. SMB monthly pooled churn 6.01% vs enterprise 1.24%.
- NRR excludes new MRR: (opening + expansion − contraction − churn) / opening. A value under 100% means existing customers' combined revenue contracted.
- Recommendation: targeted SMB onboarding experiment. Prior adoption association is not causal; simulated generator embeds churn and adoption assumptions.
- Commercialization: assumed cost to serve $35/mo and CAC $200; average SMB MRR $118.44; gross profit $83.44, payback 2.4 months; approximate LTV $83.44 / .0601 = $1,388. Do not claim inputs are measured. 
- Practice: run the queries yourself. Change segment filter and explain how counts, revenue and churn differ. Explain difference between logo churn, churned MRR and NRR.
TIM link: Fernhill Phase 1, pricing and viability in Callback and Averline.

## 2. PathPlan (Associate PM / Product Analyst / Business Systems Analyst)
- Problem: students need to sequence courses to prepare a feasible advising draft. All prototype catalog rules are fictional; never present as official advising.
- Discovery: interviews and paired Kano questions proposed, not completed. Must-be is expected; performance need increases satisfaction; attractive can delight. Importance weight is separate.
- House of Quality connects customer needs to technical metrics; multiply need weights by relationship scores and sum. All weights are illustrative.
- Select interactive planner: 4.35 weighted score vs template 3.30, integration 3.50. Sensitivity matters: if feasibility weight rises, template may become more appealing.
- Use the prototype. Move Applied analytics to Winter. You should see both same-term prerequisite and overload warnings (20 credits). Reset and export. Explain acceptance criteria.
- Proposed validation: counterbalanced usability test for task success, errors and time. Never claim observed improvements.
- Market sizing: assumed TAM 500×$12k = $6M, SAM 80×$12k = $960k, SOM 5×$12k=$60k annual. These are assumptions awaiting buyer research.
TIM link: Oriel A3 voice of customer/HoQ and WardSense concept selection; Halden market sizing and differentiation.

## 3. Support operations (Business Analyst / Operations Analyst)
- 1,000 synthetic tickets; mean cycle 17.77h, 80.2% within 24h and 19.5% reworked.
- Approval has 6.60h mean duration, ~37% of mean total. Billing/refunds are slowest. Distinguish elapsed time from productive work time.
- Map AS-IS intake → review → approval → resolution; proposed standard intake → authorization rules → exception review → resolve/audit.
- Weighted selection compares staffing, hybrid, full automation; hybrid wins with security guardrails.
- Scenario: 35% approval time reduction = 2.31h mean reduction, predicted mean 15.46h. These are hypothetical; cannot infer actual labor savings or SLA improvement without pilot.
- Test: compare matched case mix and priority; target 90% within 24h, rework <15%, no unauthorized refunds.
TIM link: WardSense design space, weighted concept choice, constraints; critical path and reliability.

## 4. Costco analysis (Financial / Investment Analyst)
- FY2024–2026 public statements: revenue $254.453B → $303.154B; operating margin 3.65% → 3.85%; diluted EPS $16.56 → $20.76.
- Operating margin = operating income / total revenue. Cash after capex = cash from operations − capital expenditures; not unlevered FCFF. YoY growth = current / prior − 1. No trading recommendation.
- Hypothetical valuation: forward EPS drives earnings-multiple value; actual market price and comparables still needed. Adjust growth + P/E and interpret.
- Phantom $5M investment: $1.6M annual cash flows discounted at 10% for 5 years yields ~+$1.07M NPV. At 11%, ~$0.91M. This project is not a Costco plan.
- Explain how increasing discount rate reduces NPV and why sensitivity matters.
TIM link: Averline financial modeling and NPV, Halden margins, ECON investment frameworks.

## Job specification alignment
Sources reviewed from O*NET and a recent early-career job description:
- BI Analysts: https://www.onetonline.org/link/summary/15-2051.01 — query data and produce reports and dashboards; identify trends, support recommendations.
- Management Analysts: https://www.onetonline.org/link/summary/13-1111.00 — analyze procedures, design solutions, document recommended changes.
- Financial and Investment Analysts: https://www.onetonline.org/link/details/13-2051.00 — quantitative analysis of financial data and business valuation.
- Associate Product Manager, Bask Health new-grad listing (university career site): https://careerdevelopment.pittstate.edu/jobs/bask-health-associate-product-manager-new-grad/ — customer problems, requirements, user stories, acceptance criteria, research, technical projects and analytics.
These examples illustrate role demands and do not guarantee eligibility or current availability.

## Suggested interview story format
Context → business question → data/limitations → method → result → recommendation → validation. Be accurate about AI assistance and what you personally verified. Replace any suggested claim with what you can actually explain and reproduce before including it in a résumé.
