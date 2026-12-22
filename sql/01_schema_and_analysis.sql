
-- Sprint 1: Business Understanding and Data Understanding
-- 1.4 Analytical Thinking from the ER Diagram

-- 1. Customer identification and segmentation
-- Table: customers
-- Columns: customer_id, first_name, last_name, segment
-- Flow: Identify each customer and their assigned segment.

-- 2. Customers with multiple bank accounts
-- Tables: customers, accounts
-- Columns: customer_id, account_id
-- Relationship: customers.customer_id = accounts.customer_id
-- Flow: Group accounts by customer and identify customers with multiple accounts.

-- 3. Accounts associated with different branches
-- Tables: branches, accounts
-- Columns: branch_id, branch_name, city, state, account_id, account_type, status
-- Relationship: branches.branch_id = accounts.branch_id
-- Flow: Compare number and types of accounts across branches.

-- 4. Customer account usage through transactions
-- Tables: customers, accounts, transactions
-- Columns: customer_id, account_id, transaction_id, transaction_type, amount, status
-- Relationships: customers → accounts → transactions
-- Flow: Connect customers to their accounts and then analyze their transactions.

-- 5. Most common transaction types and channels
-- Table: transactions
-- Columns: transaction_type, channel, transaction_id
-- Flow: Compare transaction frequency by type and channel.

-- 6. Customers with loans and loan types
-- Tables: customers, loans
-- Columns: customer_id, loan_id, loan_type, loan_status
-- Relationship: customers.customer_id = loans.customer_id
-- Flow: Connect customers to their loans and compare loan types.

-- 7. Loan payment performance
-- Tables: loans, loan_payments
-- Columns: loan_id, customer_id, loan_status, payment_id, paid_amount, days_late, status
-- Relationship: loans.loan_id = loan_payments.loan_id
-- Flow: Connect loans with payments and examine payment status and delays.

-- 8. Loan performance across branches
-- Tables: branches, loans
-- Columns: branch_id, branch_name, loan_id, loan_type, principal_amount, outstanding_balance, loan_status
-- Relationship: branches.branch_id = loans.branch_id
-- Flow: Compare loan amounts, outstanding balances, and loan statuses across branches.

-- 9. Customers with cards linked to accounts
-- Tables: customers, accounts, cards
-- Columns: customer_id, account_id, card_id, card_type, is_active
-- Relationships: customers → accounts → cards
-- Flow: Connect customers to accounts and then identify their linked cards.

-- 10. Customer usage of banking products
-- Tables: customers, accounts, cards, loans
-- Columns: customer_id, account_id, card_id, loan_id
-- Relationships: customers → accounts → cards and customers → loans
-- Flow: Bring together customers, accounts, cards, and loans to understand overall product usage.

-- Sprint 2: Database Setup

CREATE DATABASE retail_banking;
USE retail_banking;

CREATE TABLE customers (
    customer_id     VARCHAR(20) PRIMARY KEY,
    first_name      VARCHAR(50) not null,
    last_name       VARCHAR(50),
    date_of_birth   DATE,
    gender          VARCHAR(20) check (gender in ('Male','Female','Non-binary')),
    city            VARCHAR(50),
    state           VARCHAR(30),
    customer_since  DATE not null,
    kyc_status      VARCHAR(20) check (Kyc_status in ('Verified','Failed','Partial','Pending')),
    segment VARCHAR(30) NOT NULL CHECK (segment IN ('Business','Premium','Retail','Senior','Student','Wealth')),
    annual_income   DECIMAL(12,2) not null check (annual_income >= 0),
    credit_score    INT not null check (credit_score between 300 and 900), 
    is_active       VARCHAR(3) not null default 'Yes' check (is_active in ('Yes','No'))
);

CREATE TABLE branches (
    branch_id       VARCHAR(10) PRIMARY KEY,
    branch_name     VARCHAR(100) not null,
    city            VARCHAR(50),
    state           VARCHAR(30),
    region          VARCHAR(30),
    opening_date    DATE not null,
    employee_count  INT check (employee_count >=0)
);

CREATE TABLE accounts (
    account_id        VARCHAR(20) PRIMARY KEY,
    customer_id       VARCHAR(20) not null,
    branch_id         VARCHAR(10) not null,
    account_type      VARCHAR(30) not null check(account_type in ('IRA','Money Market','Savings','Certificate of Deposit','Checking','Business Checking')),
    open_date         DATE,
    close_date        varchar(30),
    current_balance   DECIMAL(15,2) not null default 0,
    interest_rate     DECIMAL(5,2) check (interest_rate >= 0),
    overdraft_limit   DECIMAL(12,2) default 0 check(overdraft_limit >= 0),
    status            VARCHAR(20) not null check (status in ('Active','Closed')),
	foreign key (customer_id) references customers(customer_id),
    foreign key (branch_id) references branches(branch_id)
);

CREATE TABLE loans(
    loan_id             VARCHAR(20) PRIMARY KEY,
    customer_id         VARCHAR(20) not null,
    branch_id           VARCHAR(10) not null,
    loan_type           VARCHAR(30) not null check (loan_type in ('Business','Credit Builder','Personal','Education','Home','Auto')),
    principal_amount    DECIMAL(15,2) not null check(principal_amount >0),
    interest_rate       DECIMAL(5,2)not null check(interest_rate >=0),
    tenure_months       INT not null check(tenure_months >0),
    disbursement_date   DATE,
    maturity_date       DATE,
    emi_amount          DECIMAL(12,2)not null check(emi_amount>0),
    outstanding_balance DECIMAL(15,2)not null check(outstanding_balance >=0),
    loan_status         VARCHAR(30)not null check(loan_status in ('Active','Closed','Defaulted','In Arrears')),
    purpose             VARCHAR(50),
    foreign key (customer_id) references customers(customer_id),
    foreign key (branch_id) references branches(branch_id)
);

CREATE TABLE loan_payments (
    payment_id        VARCHAR(20) PRIMARY KEY,
    loan_id           VARCHAR(20) not null,
    payment_date      DATE,
    scheduled_amount  DECIMAL(12,2)not null check(scheduled_amount >0),
    paid_amount       DECIMAL(12,2)not null check(paid_amount >=0),
    principal_paid    DECIMAL(12,2)check(principal_paid >=0),
    interest_paid     DECIMAL(12,2)check(interest_paid >=0),
    penalty           DECIMAL(12,2) default 0 check(penalty >= 0),
    days_late         INT default 0 check(days_late>=0),
    payment_method    VARCHAR(30) check (payment_method in('Bank Transfer','Cash','Credit Card','Debit Card','Online Banking','Cheque','Auto Debit')),
    status            VARCHAR(20) not null check(status in ('Paid','Late','Missed','Pending')),
    foreign key (loan_id) references loans(loan_id)
);

CREATE TABLE cards (
    card_id              VARCHAR(20) PRIMARY KEY,
    account_id           VARCHAR(20) not null,
    card_type            VARCHAR(20) not null check(card_type in ('Debit','Credit')),
    issue_date           DATE,
    expiry_date          DATE,
    credit_limit         DECIMAL(12,2) check (credit_limit >= 0),
    outstanding_balance  DECIMAL(12,2) default 0 check(outstanding_balance >=0),
    reward_points        INT default 0 check(reward_points >=0),
    is_active            VARCHAR(3) not null default 'Yes' check(is_active in('Yes','No')),
    network              VARCHAR(20) check (network in ('Visa','Mastercard','Discover','American Express')),
    foreign key (account_id) references accounts (account_id)
);

CREATE TABLE transactions (
    transaction_id     VARCHAR(20) PRIMARY KEY,
    account_id         VARCHAR(20) not null,
    transaction_date   DATE,
    transaction_time   TIME,
    transaction_type   VARCHAR(30) not null check (transaction_type in('Fee','Debit','Credit','Transfer','Interest','ATM Withdrawal')),
    amount             DECIMAL(15,2) check (amount > 0),
    channel            VARCHAR(30) check ( channel in ('Online','POS','Branch','ATM','Mobile','Wire Transfer')),
    description        VARCHAR(50),
    balance_after      DECIMAL(15,2),
    status             VARCHAR(20) not null check(status in ('Completed','Failed','Pending')),
    foreign key (account_id) references accounts (account_id)
);

-- run after importing data
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
update accounts
set close_date = null
where close_date = '';

SET SESSION sql_safe_updates = @previous_safe_updates;

alter table accounts
modify column close_date date;

describe accounts;

-- Sprint 3: Basic Analysis / Data Exploration

USE retail_banking;
-- 1. What is the total number of customers?
SELECT COUNT(*) AS total_customers
FROM customers;
-- 2. What is the total number of accounts?
SELECT COUNT(*) AS total_accounts
FROM accounts;
-- 3. What are the different account types available?
SELECT DISTINCT account_type
FROM accounts;
-- 4. How many customers are currently active?
SELECT COUNT(*) AS active_customers
FROM customers
WHERE is_active = 'Yes';
-- 5. What are the different transaction types available?
SELECT DISTINCT transaction_type
FROM transactions;
-- 6. What is the total amount of completed transactions?
SELECT SUM(amount) AS total_completed_transactions
FROM transactions
WHERE status = 'Completed';
-- 7. What are the different loan types available?
SELECT DISTINCT loan_type
FROM loans;
-- 8. What is the total number of loans?
SELECT COUNT(*) AS total_loans
FROM loans;
-- 9. What are the different card types available?
SELECT DISTINCT card_type
FROM cards;
-- 10. What is the total outstanding loan balance?
SELECT SUM(outstanding_balance) AS total_outstanding_loan_balance
FROM loans;

-- Sprint 4: Objective-Based Analysis
-- 4.1  Understand Customer Profile and Segmentation
-- Business Objective: The bank wants to understand its customer base and identify differences between customer groups.

-- 1. What is the distribution of customers across different customer segments?
SELECT 
    segment,
    COUNT(*) AS customer_count
FROM customers
GROUP BY segment
ORDER BY customer_count DESC; 
-- 2. How does average income differ across customer segments?
SELECT 
    segment,
    ROUND(AVG(annual_income), 2) AS avg_annual_income,
    MIN(annual_income) AS min_income,
    MAX(annual_income) AS max_income
FROM customers
GROUP BY segment
ORDER BY avg_annual_income DESC;
-- 3. How does credit score differ across customer segments?
SELECT 
    segment,
    ROUND(AVG(credit_score), 2) AS avg_credit_score,
    MIN(credit_score) AS min_credit_score,
    MAX(credit_score) AS max_credit_score
FROM customers
GROUP BY segment
ORDER BY avg_credit_score DESC;
-- 4. Which customer segments have the highest active-customer rate?
SELECT 
    segment,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN is_active = 'Yes' THEN 1 ELSE 0 END) AS active_customers,
    ROUND(100.0 * SUM(CASE WHEN is_active = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),2) AS active_rate
FROM customers
GROUP BY segment
ORDER BY active_rate DESC;
-- 5. How does KYC verification status vary across customer segments?
SELECT 
    segment,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN kyc_status = 'Verified' THEN 1 ELSE 0 END) AS verified,
    SUM(CASE WHEN kyc_status = 'Partial' THEN 1 ELSE 0 END) AS partial,
    SUM(CASE WHEN kyc_status = 'Pending' THEN 1 ELSE 0 END) AS pending,
    SUM(CASE WHEN kyc_status = 'Failed' THEN 1 ELSE 0 END) AS failed
FROM customers
GROUP BY segment
ORDER BY segment;
-- 6. What is the average customer tenure across different segments?
SELECT 
    segment,
    ROUND(AVG(TIMESTAMPDIFF(YEAR, customer_since, CURDATE())),2) AS avg_tenure_years
FROM customers
GROUP BY segment
ORDER BY avg_tenure_years DESC;


-- 4.2 Understand Account Usage and Branch Activity
-- Business Objective: The bank wants to understand how its accounts are being used and how account activity differs across account types and branches.

-- 1. What is the distribution of accounts across different account types?
SELECT 
    account_type,
    COUNT(*) AS account_count
FROM accounts
GROUP BY account_type
ORDER BY account_count DESC;
-- 2. What is the average account balance across different account types?
SELECT 
    account_type,
    ROUND(AVG(current_balance), 2) AS avg_balance,
    MIN(current_balance) AS min_balance,
    MAX(current_balance) AS max_balance
FROM accounts
GROUP BY account_type
ORDER BY avg_balance DESC;
-- 3. How does account activity differ across different account types?
SELECT 
    account_type,
    COUNT(*) AS total_accounts,
    SUM(CASE WHEN status = 'Active' THEN 1 ELSE 0 END) AS active_accounts,
    SUM(CASE WHEN status = 'Closed' THEN 1 ELSE 0 END) AS closed_accounts
FROM accounts
GROUP BY account_type
ORDER BY active_accounts DESC;
-- 4. Which branches have the highest number of active accounts?
SELECT b.branch_id,b.branch_name,b.city,b.state,COUNT(a.account_id) AS active_accounts
FROM accounts a
JOIN branches b 
    ON a.branch_id = b.branch_id
WHERE a.status = 'Active'
GROUP BY b.branch_id, b.branch_name, b.city, b.state
ORDER BY active_accounts DESC;
-- 5. How do interest rates differ across different account types?
SELECT 
    account_type,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,
    MIN(interest_rate) AS min_interest_rate,
    MAX(interest_rate) AS max_interest_rate
FROM accounts
GROUP BY account_type
ORDER BY avg_interest_rate DESC;
-- 6. How do account balances differ between active and closed accounts?
SELECT 
    status,
    COUNT(*) AS account_count,
    ROUND(AVG(current_balance), 2) AS avg_balance,
    ROUND(SUM(current_balance), 2) AS total_balance
FROM accounts
GROUP BY status
ORDER BY status;

-- 4.3 Transactions
-- Compare all recorded amounts, including transactions that did not complete.
SELECT transaction_type, COUNT(*) AS transaction_count,
       ROUND(SUM(amount), 2) AS recorded_amount,
       ROUND(100.0 * SUM(amount) / NULLIF((SELECT SUM(amount) FROM transactions), 0), 2) AS share_of_amount_pct
FROM transactions
GROUP BY transaction_type
ORDER BY recorded_amount DESC;

-- Reproduce the report's flow convention for completed transactions.
-- Transfer directions are unknown. Show interest separately because the file
-- does not say whether it was paid to the customer or charged to the account.
SELECT ROUND(credits, 2) AS credits,
       ROUND(assumed_outflows, 2) AS assumed_outflows,
       ROUND(interest, 2) AS unclassified_interest,
       ROUND(credits - assumed_outflows, 2) AS net_excluding_interest
FROM (
    SELECT SUM(CASE WHEN transaction_type = 'Credit' THEN amount ELSE 0 END) AS credits,
           SUM(CASE WHEN transaction_type IN ('Debit', 'Fee', 'ATM Withdrawal', 'Transfer')
                    THEN amount ELSE 0 END) AS assumed_outflows,
           SUM(CASE WHEN transaction_type = 'Interest' THEN amount ELSE 0 END) AS interest
    FROM transactions
    WHERE status = 'Completed'
) AS completed;

-- 4.4 Loan balances and repayment status
SELECT loan_type, COUNT(*) AS loans_issued,
       SUM(CASE WHEN loan_status = 'Active' THEN 1 ELSE 0 END) AS active_loans,
       SUM(CASE WHEN loan_status IN ('Defaulted', 'In Arrears') THEN 1 ELSE 0 END) AS loans_at_risk,
       ROUND(100.0 * SUM(CASE WHEN loan_status IN ('Defaulted', 'In Arrears') THEN 1 ELSE 0 END)
             / COUNT(*), 2) AS at_risk_pct,
       ROUND(SUM(principal_amount), 2) AS principal,
       ROUND(AVG(tenure_months), 2) AS mean_tenure_months,
       ROUND(AVG(interest_rate), 2) AS mean_interest_rate
FROM loans
GROUP BY loan_type
ORDER BY at_risk_pct DESC;

SELECT ROUND(SUM(principal_amount), 2) AS disbursed,
       ROUND(SUM(outstanding_balance), 2) AS outstanding,
       ROUND(100.0 * (SUM(principal_amount) - SUM(outstanding_balance))
             / NULLIF(SUM(principal_amount), 0), 2) AS principal_reduction_pct
FROM loans;

-- 4.5 Card activity
SELECT card_type, COUNT(*) AS cards_issued,
       SUM(CASE WHEN is_active = 'Yes' THEN 1 ELSE 0 END) AS active_cards,
       ROUND(100.0 * SUM(CASE WHEN is_active = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS active_pct,
       ROUND(AVG(credit_limit), 2) AS mean_limit, ROUND(AVG(reward_points), 2) AS mean_points
FROM cards
GROUP BY card_type
ORDER BY card_type;

SELECT network, ROUND(SUM(outstanding_balance), 2) AS credit_balance
FROM cards
WHERE card_type = 'Credit'
GROUP BY network
ORDER BY credit_balance DESC;
