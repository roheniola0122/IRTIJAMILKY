"""Rebuild the simulated tables and all published query outputs using Python 3 + SQLite.
The simulation is intentionally illustrative, not employer or customer data.
"""
import sqlite3, random, csv, json
from pathlib import Path
from datetime import date, timedelta
P=Path(__file__).parent
rng=random.Random(172)
db=sqlite3.connect(P/'portfolio.sqlite')
db.row_factory=sqlite3.Row
db.executescript("""DROP TABLE IF EXISTS customers; DROP TABLE IF EXISTS monthly_subscriptions; DROP TABLE IF EXISTS tickets; DROP TABLE IF EXISTS financials;
CREATE TABLE customers(customer_id INTEGER PRIMARY KEY, segment TEXT NOT NULL, signup_month TEXT NOT NULL, channel TEXT NOT NULL);
CREATE TABLE monthly_subscriptions(customer_id INTEGER REFERENCES customers, month TEXT, mrr INTEGER CHECK(mrr>=0), active INTEGER CHECK(active IN(0,1)), adopted INTEGER CHECK(adopted IN (0,1)), PRIMARY KEY(customer_id,month));
CREATE TABLE tickets(ticket_id INTEGER PRIMARY KEY, category TEXT, priority TEXT, opened TEXT, intake_hours REAL, review_hours REAL, approval_hours REAL, resolution_hours REAL, reworked INTEGER);
CREATE TABLE financials(fiscal_year INTEGER PRIMARY KEY, revenue_m REAL, operating_income_m REAL, net_income_m REAL, operating_cashflow_m REAL, capex_m REAL, diluted_eps REAL);
""")
months=[f'2025-{m:02d}' for m in range(1,13)]
for i in range(1,801):
    seg=rng.choices(['SMB','Mid-market','Enterprise'],[.59,.30,.11])[0]
    start=rng.choices(range(12),weights=[26]+[6]*11)[0]
    ch=rng.choices(['Self-serve','Sales-assisted','Partner'], [0.75,0.15,0.1] if seg=='SMB' else [.15,.7,.15])[0]
    db.execute("INSERT INTO customers VALUES(?,?,?,?)",(i,seg,months[start],ch))
    base={'SMB':99,'Mid-market':349,'Enterprise':999}[seg]+rng.randint(0,4)*{'SMB':10,'Mid-market':25,'Enterprise':75}[seg]
    adopted=0
    active=1
    for m in range(start,12):
        if m>start and active:
            if not adopted and rng.random()<{'SMB':.12,'Mid-market':.22,'Enterprise':.30}[seg]: adopted=1
            hazard={'SMB':.075,'Mid-market':.035,'Enterprise':.018}[seg]*(.58 if adopted else 1)
            if rng.random()<hazard: active=0; base=0
            elif rng.random()<.10: base=round(base*1.10)
            elif rng.random()<.09: base=round(base*.85)
        db.execute("INSERT INTO monthly_subscriptions VALUES(?,?,?,?,?)",(i,months[m],base if active else 0,active,adopted if active else 0))
for i in range(1,1001):
    cat=rng.choices(['Billing','Account access','Product issue','Refund'],[.25,.25,.33,.17])[0]
    pri=rng.choices(['Standard','Urgent'],[.82,.18])[0]
    reworked=int(rng.random()<(.30 if cat in ['Refund','Billing'] else .13))
    intake=rng.gammavariate(2,.8)
    review=rng.gammavariate(2,2.1)*(1.5 if reworked else 1)
    approval=rng.gammavariate(2,5.5 if cat in ['Billing','Refund'] else 1.2)*(1.6 if reworked else 1)
    resolve=rng.gammavariate(2,2.4)*(1.3 if reworked else 1)
    if pri=='Urgent': intake*=.5; review*=.7; approval*=.75
    opened=(date(2025,10,1)+timedelta(days=rng.randrange(90))).isoformat()
    db.execute("INSERT INTO tickets VALUES(?,?,?,?,?,?,?,?,?)",(i,cat,pri,opened,*[round(x,2) for x in [intake,review,approval,resolve]],reworked))
# Costco FY2026 Annual Report, consolidated statements, pages 38 and 42; USD millions except EPS.
db.executemany("INSERT INTO financials VALUES(?,?,?,?,?,?,?)",[(2024,254453,9285,7367,11339,4710,16.56),(2025,275235,10383,8099,13335,5498,18.21),(2026,303154,11685,9226,15817,6435,20.76)])
db.commit()
for table in ['customers','monthly_subscriptions','tickets','financials']:
    rows=db.execute(f'SELECT * FROM {table}')
    with (P/f'{table}.csv').open('w',newline='') as f:
        writer=csv.writer(f); writer.writerow([c[0] for c in rows.description]); writer.writerows(rows)
# Each query is defined in named sections in the downloadable SQL file.
queries=(P/'analysis.sql').read_text().split('-- QUERY: ')[1:]
out={}
for q in queries:
    name,sql=q.split('\n',1)
    out[name.strip()]=[dict(x) for x in db.execute(sql)]
assert db.execute('PRAGMA integrity_check').fetchone()[0]=='ok'
assert not db.execute('SELECT customer_id,month,COUNT(*) FROM monthly_subscriptions GROUP BY 1,2 HAVING COUNT(*)>1').fetchall()
for row in out['mrr_bridge']:
    assert row['closing_mrr'] == row['opening_mrr']+row['new_mrr']+row['expansion']-row['contraction']-row['churn_mrr'],row
(P/'results.json').write_text(json.dumps(out,indent=2))
print(json.dumps(out,indent=2))
