# Irtija Milky

Hi, I’m Irtija. I’m a fourth-year Technology & Information Management student at UC Santa Cruz, graduating in June 2027. I’m interested in analytics, business operations, product and finance. I previously worked as a business office assistant at UCSC TAPS, where I used Excel, maintained records and assisted visitors.

This repository contains my portfolio and the files behind its projects. AutoScope combines my interest in cars with Python; the other exercises let me explore topics from my coursework.

[Live portfolio](https://roheniola0122.github.io/IRTIJAMILKY/) · [LinkedIn](https://www.linkedin.com/in/irtija-milky-9bb89629b/) · [GitHub profile](https://github.com/roheniola0122)

## Projects — start here

| Project | What it demonstrates | Files to review |
| --- | --- | --- |
| [AutoScope](https://roheniola0122.github.io/IRTIJAMILKY/autoscope.html) | Python, Pandas, Streamlit, used-car data analysis | [Python project repository](https://github.com/roheniola0122/autoscope-car-market-analyzer) |
| [Subscription analytics](https://roheniola0122.github.io/IRTIJAMILKY/subscription-health.html) | SQL joins, retention, revenue and customer segmentation | [SQL queries](analysis.sql) · [SQLite database](portfolio.sqlite) · [Customers](customers.csv) · [Subscriptions](monthly_subscriptions.csv) |
| [PathPlan](https://roheniola0122.github.io/IRTIJAMILKY/pathplan.html) | Requirements, prioritization, MVP design | [Product brief](product-brief.md) · [Prototype](https://roheniola0122.github.io/IRTIJAMILKY/pathplan.html) |
| [Support workflow](https://roheniola0122.github.io/IRTIJAMILKY/workflow-redesign.html) | Process analysis, bottlenecks, service levels | [Operations brief](operations-brief.md) · [Ticket data](tickets.csv) |
| [Costco financial analysis](https://roheniola0122.github.io/IRTIJAMILKY/investment-analysis.html) | Financial statements, margins, growth and valuation assumptions | [Financial data](financials.csv) · [Investment brief](investment-brief.md) |

## Run the SQL analysis

1. Download the repository using **Code → Download ZIP**, then extract it.
2. Open `portfolio.sqlite` in [DB Browser for SQLite](https://sqlitebrowser.org/) and select **Execute SQL**.
3. Start with this query to see the customer count:

```sql
SELECT COUNT(*) AS customer_count FROM customers;
```

Expected result: 800. See [analysis.sql](analysis.sql) for the full queries. Alternatively, with SQLite installed, run `sqlite3 portfolio.sqlite < analysis.sql` in the extracted folder. The existing database is ready to query; running [rebuild.py](rebuild.py) is optional and regenerates the data and output files using Python 3.

## Other files

- `index.html`, other HTML pages, styles.css, home.js, app.js and data.js: website and interactive prototypes, not separate analyses.
- `results.json`: query results for the website.
- [Project data and methods](project-files-readme.md): dataset definitions, sources and limitations.

AutoScope was an earlier Python project; its original CSV is not included in the repository. The other four projects are coursework-inspired practice exercises developed with AI assistance, not employer or client work. The subscription and ticket data are simulated, PathPlan is an unvalidated concept, and the finance scenarios use stated assumptions. The aim is to apply coursework and practice reproducible analysis.
