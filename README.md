# Retail Banking Customer, Account & Loan Analytics (SQL Project)

A SQL-based exploratory and business analysis project on a retail banking dataset — covering customers, accounts, branches, cards, loans, and transactions. Built as part of the Innomatics Research Labs Data Science program.

## 📌 Project Overview

- Analyzes a retail banking dataset covering **500 customers, 700 accounts, 300 loans, 600 cards, 5,000 transactions, and 40 branches**.
- Goal: explore how customers behave, how products perform, and where risks or opportunities exist.
- Approach: SQL used to query, join, and aggregate the data into concrete business insights.

## 🏦 Business Scenario

A retail bank wants to better understand its own operations. Its data is spread across separate systems — customers, accounts, cards, loans, and transactions — with no unified view connecting them. This project answers:

- Which customers are most valuable?
- Which loans are underperforming?
- Which products are actually being used?
- Where is money flowing in or out of the bank?

## 🎯 Business Objectives

1. Understand the customer base (segment, income, credit score, KYC status)
2. Understand account usage across account types and branches
3. Analyze transaction patterns and money flow
4. Evaluate loan performance and repayment behaviour
5. Understand card usage and product engagement

## 🗂️ Repository Structure

```
├── sql/
│   ├── 01_schema_and_analysis.sql        # DB schema, table creation, Sprint 3 & 4 SQL queries
│   └── 02_findings_and_recommendations.sql  # Findings, insights & recommendations (as SQL comments)
├── data/                                  # Source CSV files used to populate the database
│   ├── customers.csv
│   ├── accounts.csv
│   ├── branches.csv
│   ├── cards.csv
│   ├── loans.csv
│   └── loan_payments.csv
├── docs/
│   └── Retail_Banking_Project_Report.pptx # Final project presentation
└── README.md
```

## 🗃️ Database Schema (ER Overview)

7 relational tables: `customers`, `accounts`, `branches`, `loans`, `loan_payments`, `cards`, `transactions`.

- `customers.customer_id` → `accounts.customer_id` / `loans.customer_id`
- `accounts.account_id` → `cards.account_id` / `transactions.account_id`
- `loans.loan_id` → `loan_payments.loan_id`
- `branches.branch_id` → `accounts.branch_id` / `loans.branch_id`

## 🔑 Key Findings

- **Loan risk:** 50–62% of loans per type are Defaulted or In Arrears; only ~26% of principal repaid to date.
- **Card adoption:** ~94% of issued cards (Credit & Debit) are inactive — a major product-engagement gap.
- **Retention gap:** Senior and Premium customers have the highest income but the lowest active rates.
- **Deposit value:** CD and IRA accounts hold the highest balances & interest rates — the bank's real deposit strength.
- **KYC gaps:** No customer segment exceeds ~40% fully "Verified" KYC status.
- **Transaction flow:** Recorded outflows are ~3x recorded inflows on completed transactions — flagged for data validation.

Full analysis, charts, and business recommendations are in [`docs/Retail_Banking_Project_Report.pptx`](docs/Retail_Banking_Project_Report.pptx).

## 🛠️ Tools Used

- SQL (MySQL syntax)
- PowerPoint (project presentation)

## 👤 Author

[Sliveru charan teja ] — Innomatics Research Labs
[LinkedIn](#) · [GitHub](#)
