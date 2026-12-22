-- Sprint 5: Findings, Business Insights, and Recommendations
-- (Based on results of the Sprint 3 and Sprint 4 queries run against retail_banking)

-- ============================================================
-- SECTION A: KEY FINDINGS
-- ============================================================

-- A.1 Customer Base Overview
-- Total customers: 500 | Active customers: 375 (75%)
-- Total accounts: 700 | Total loans: 300 | Total cards: 600 | Total transactions: 5,000
-- Finding: 1 in 4 customers is currently inactive, which is a meaningful churn base to investigate.

-- A.2 Customer Segmentation (4.1)
-- Segment sizes: Student(100) > Business(97) > Retail(80) > Premium(76) > Wealth(74) > Senior(73)
-- Highest avg income: Premium ($158,667.68), Student ($158,116.81), Senior ($156,745.53)
-- Lowest avg income: Retail ($140,525.70)
-- Credit scores are nearly flat across segments (679-687) -> segment is NOT a strong
-- differentiator of credit risk.
-- Active rate is LOWEST for Senior (65.75%) and Premium (69.74%), despite these being
-- among the highest-income segments -> retention gap in high-value customers.
-- KYC verification is weak across the board: no segment exceeds ~40% fully "Verified"
-- (e.g. Business: 29/97 verified, Senior: 17/73 verified).
-- Average tenure is similar across segments (8.2 - 9.2 years) -> tenure is not
-- concentrated in any one segment.

-- A.3 Accounts and Branch Activity (4.2)
-- Most common account type: IRA (136 accounts); least common: Checking (103 accounts)
-- Highest average balances: Certificate of Deposit ($22,056.62), IRA ($21,279.47)
-- Lowest average balances: Savings ($4,924.70), Checking ($3,963.92)
-- Highest interest rates paid: CD (4.62%), IRA (3.78%); lowest: Checking (0.24%)
-- Top branches by active accounts: San Diego (BR004, 23), Pittsburgh (BR011, 20),
-- Washington DC branches (BR005/BR023/BR040, 16-19 each)
-- All 203 Closed accounts show a $0.00 balance -> balances are fully zeroed out on closure
-- (consistent behavior, useful to know before running further balance-based analysis).

-- A.4 Transaction Patterns (4.3)
-- Transaction volume and value are evenly spread across types (15.3% - 17.8% of value each)
-- -> no single transaction type dominates bank activity.
-- Inflow (Credit, completed): $2,338,007.84
-- Outflow (Debit+Fee+ATM Withdrawal+Transfer, completed): $6,449,070.35
-- Difference excluding interest: -$4,111,062.51. The data does not identify transfer direction.
-- Counting $2,189,474.17 in interest as an outflow reproduces the earlier total.
-- That alternative gives -$6,300,536.68, but the data does not specify the sign of interest.
-- Finding: Recorded outflows are nearly 3x recorded inflows among completed transactions.

-- A.5 Loan Performance (4.4)
-- Defaulted + In Arrears loans make up roughly 51.1-62.5% of every loan type's book:
--   Auto: 30/48 (62.5%) Defaulted/In Arrears, only 5 still Active
--   Business: 29/52 (55.8%) Defaulted/In Arrears
--   Education: 34/64 (53.1%) Defaulted/In Arrears -- largest loan book by principal ($15.74M)
-- Total disbursed: $72,210,276.19 | Total outstanding: $53,441,891.25
-- Percent of principal repaid to date: 25.99%
-- Auto loans have the longest average tenure (133.75 months) and the LOWEST average
-- interest rate (10.06%) of all loan types, yet the highest combined default and arrears rate -> possible
-- pricing/risk mismatch.

-- A.6 Card Usage (4.5)
-- The share of cards currently active is low across both card types:
--   Credit cards: 15 active / 242 total (6.2% active)
--   Debit cards: 22 active / 358 total (6.1% active)
-- Average credit limit on credit cards: $24,294.58
-- Outstanding credit card balances are fairly even across networks:
--   Discover $691,961.94 | American Express $645,180.05 | Mastercard $567,304.97 | Visa $552,667.62
-- Reward points are similar for Credit (24,790.12 avg) and Debit (24,490.41 avg) cards.

-- ============================================================
-- SECTION B: BUSINESS INSIGHTS
-- ============================================================

-- B.1 The bank's real deposit value sits in long-horizon products (CD, IRA), not in
--     everyday transactional accounts (Checking, Savings), both in balance size and
--     interest rate paid.
-- B.2 The loan portfolio is high-risk: default/arrears rates near 51.1-62.5% per loan type
--     and only ~26% of principal recovered so far signal underwriting and/or collections
--     issues, most severe in Auto and Education lending.
-- B.3 About 94% of issued cards are inactive. The snapshot does not distinguish
--     cards that were never activated from cards that later became inactive.
-- B.4 High-income segments (Senior, Premium) are also the least engaged (lowest active
--     rates) -- a retention risk concentrated exactly where customer value is highest.
-- B.5 KYC completion is weak bank-wide, which is both a compliance exposure and likely
--     a drag on product usage (incomplete KYC customers may be restricted from full
--     product access).
-- B.6 Completed credits fall $4.11M short of assumed outflows excluding interest.
--     Confirm transfer and interest directions before interpreting this as net cash flow.

-- ============================================================
-- SECTION C: FINAL CONCLUSIONS & RECOMMENDATIONS
-- ============================================================

-- C.1 Loans: Tighten underwriting criteria for Auto and Business loans; prioritize
--     collections outreach on In-Arrears accounts before they roll into Default;
--     re-evaluate Auto loan pricing given its low rate but high default rate.
-- C.2 Cards: Launch a card-activation campaign (e.g. first-use incentives, reminders)
--     and review the card issuance/onboarding process to understand why ~94% of
--     issued cards are currently inactive.
-- C.3 Retention: Build targeted re-engagement programs for Senior and Premium
--     customers to protect high-income relationships showing below-average activity.
-- C.4 KYC / Compliance: Prioritize clearing Pending and Failed KYC cases across all
--     segments; incomplete KYC likely suppresses both compliance standing and product
--     usage.
-- C.5 Data Quality: Confirm whether the negative net transaction flow reflects true
--     customer behavior or a categorization/data-generation gap before relying on it
--     for liquidity or cash-flow decisions.
-- C.6 Cross-sell / Deposits: Promote CD and IRA products to single-account,
--     Checking/Savings-only customers to grow both balances and product stickiness,
--     since these products carry the highest balances and interest rates in the book.
