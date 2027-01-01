# Irtija Milky

I'm a senior at UC Santa Cruz studying Technology & Information Management, graduating in June 2027. I'm interested in product management, business operations and using data to make better decisions.

[Portfolio](https://roheniola0122.github.io/IRTIJAMILKY/) | [LinkedIn](https://www.linkedin.com/in/irtija-milky-9bb89629b/)

## Selected projects

| Project | What I explored | Details |
| --- | --- | --- |
| AutoScope | Comparing used-car listings by price, mileage, year and brand using Python. | [Dashboard overview](https://roheniola0122.github.io/IRTIJAMILKY/autoscope.html) · [Python code](https://github.com/roheniola0122/autoscope-car-market-analyzer) |
| PathPlan | Making degree planning easier for students through a prototype and feature prioritization. | [Prototype](https://roheniola0122.github.io/IRTIJAMILKY/pathplan.html) · [Product brief](project-files/product-brief.md) |
| Support workflow | Finding delays in a simulated support process and proposing a simpler workflow. | [Case study](https://roheniola0122.github.io/IRTIJAMILKY/workflow-redesign.html) · [Operations brief](project-files/operations-brief.md) |
| Subscription analytics | Exploring recurring revenue, customer retention and churn with SQL. | [Case study](https://roheniola0122.github.io/IRTIJAMILKY/subscription-health.html) · [Queries](project-files/analysis.sql) |

## Exploring the files

- The HTML pages are the website. [assets/](assets/) contains its styles, scripts and images.
- [project-files/](project-files/) contains the SQL, datasets, project briefs and reproducibility notes.
- [Data sources and methods](project-files/project-files-readme.md)
- Additional practice exercise: [financial analysis](https://roheniola0122.github.io/IRTIJAMILKY/investment-analysis.html) ([notes](project-files/investment-brief.md)).

To try the SQL work, download the repository and open `project-files/portfolio.sqlite` in DB Browser for SQLite. Run `SELECT COUNT(*) FROM customers;` to check that the database loads (800 customers). The rest of the queries are in `project-files/analysis.sql`. To rebuild, run `python project-files/rebuild.py`.

These are personal learning projects, not client work. The subscription and support datasets are simulated, PathPlan is a concept prototype, and AutoScope's original dataset is not included. I used AI assistance on the coursework-inspired exercises and am continuing to review and improve the code and analysis.
