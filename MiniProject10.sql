SHOW DATABASES;
DROP DATABASE IF EXISTS bank_db;
CREATE DATABASE bank_db;
USE bank_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    risk_level VARCHAR(20)
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(20),
    balance DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    transaction_type VARCHAR(10),
    amount DECIMAL(10,2),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

INSERT INTO customers VALUES
(1, 'Alice', NULL),
(2, 'Bob', NULL),
(3, 'Charlie', NULL);

INSERT INTO accounts VALUES
(101, 1, 'Savings', 5000.00),
(102, 2, 'Current', 15000.00),
(103, 3, 'Savings', 800.00),
(104, 2, 'Savings', 0.00);

INSERT INTO transactions VALUES
(1, 101, 'Deposit', 5000.00, '2025-07-01'),
(2, 102, 'Deposit', 10000.00, '2025-07-02'),
(3, 102, 'Withdrawal', 3000.00, '2025-07-03'),
(4, 103, 'Deposit', 800.00, '2025-07-04');

SELECT * FROM accounts
WHERE account_id NOT IN (
    SELECT DISTINCT account_id FROM transactions
);

SELECT c.customer_name, a.account_type, a.balance
FROM customers c
INNER JOIN accounts a ON c.customer_id = a.customer_id;

SELECT c.customer_id, c.customer_name, SUM(t.amount) AS total_deposits
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN transactions t ON a.account_id = t.account_id
WHERE t.transaction_type = 'Deposit'
GROUP BY c.customer_id, c.customer_name;

SELECT customer_id, account_id, balance,
    CASE
        WHEN balance < 1000 THEN 'High'
        WHEN balance BETWEEN 1000 AND 10000 THEN 'Medium'
        ELSE 'Low'
    END AS risk_level
FROM accounts;

SELECT account_id, transaction_date, 
       SUM(CASE WHEN transaction_type = 'Deposit' THEN amount ELSE -amount END) AS daily_change
FROM transactions
GROUP BY account_id, transaction_date;

SELECT * FROM transactions
WHERE account_id IN (SELECT account_id FROM accounts WHERE account_type = 'Savings')
UNION ALL
SELECT * FROM transactions
WHERE account_id IN (SELECT account_id FROM accounts WHERE account_type = 'Current');
