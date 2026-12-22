# Retail banking analytics

I used MySQL to connect seven tables and examine customer activity, accounts, loan balances and card usage. The dataset contains **500 customers, 700 accounts, 300 loans, 2,000 loan payments, 600 cards, 5,000 transactions and 40 branches**.

[SQL analysis](sql/01_schema_and_analysis.sql) · [Findings and recommendations](sql/02_findings_and_recommendations.sql) · [Original presentation](docs/Retail_Banking_Project_Report.pptx) · [Source data](data)

## What the data shows

| Question | Finding | What to check next |
| --- | --- | --- |
| How many customers were active? | 375 of 500. Senior customers had the lowest active rate at 65.75%, followed by Premium at 69.74%. | Compare activity with tenure and product mix. |
| Which accounts held the largest balances? | Certificates of deposit averaged $22,056.62 and IRA accounts averaged $21,279.47. | Separate open accounts from closed accounts, which all had zero balances. |
| Which loans had the most repayment problems? | 30 of 48 auto loans were in arrears or default, the largest share at 62.5%. | Review repayment histories and compare loans of similar ages. |
| Were cards active? | Only 15 of 242 credit cards and 22 of 358 debit cards were active. | Distinguish cards that were never activated from ones that later became inactive. |

### Reconciling transaction amounts

Completed credits totalled **$2,338,007.84**. Counting debit, fee, cash withdrawal and transfer entries as outflows gives **$6,449,070.35**. The difference is **−$4,111,062.51**.

The earlier figure of −$6,300,536.68 also subtracts $2,189,474.17 in interest. The CSV provides no direction for interest or transfers. Section 4.3 reports interest separately and makes the transfer assumption explicit. Actual net cash flow remains uncertain.

## Reproduce the analysis

1. Open [the schema and queries](sql/01_schema_and_analysis.sql) in MySQL Workbench. Run the database and table creation statements up to the `-- run after importing data` marker.
2. Import the [seven CSVs](data) into the matching tables. Use the first row as column names. Start with `customers` and `branches`, then `accounts` and `loans`, then `cards`, `transactions` and `loan_payments`.
3. Resume at the marker to convert blank account closing dates to SQL `NULL` and run the 28 analysis queries.
4. Compare your output with [the findings](sql/02_findings_and_recommendations.sql). This file contains commentary. The tenure query uses the current date, so its results change over time.

Built as part of the Innomatics Research Labs Data Science program.

---

[Charan Teja Siliveru](https://github.com/flame2498) · [Project portfolio](https://github.com/flame2498/flame2498#readme)
