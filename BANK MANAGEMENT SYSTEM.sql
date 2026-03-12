CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50)
);
select * from customers;
 
 alter table customers modify customer_id  int auto_increment;


INSERT INTO customers 
VALUES (12026,'Venkatesan','venkat@gmail.com','9876543210','Chennai');

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(20),
    balance DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
INSERT INTO accounts 
VALUES (2001,12026,'savings',5500.20);

select * from accounts;

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(10,2),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);
insert into transactions values(91,2001,"withdraw",15000.00,curdate());

ALTER TABLE transactions
MODIFY transaction_type ENUM('Deposit','Withdrawal','Transfer','UPI');

update transactions set transaction_type ='Withdrawal' where transaction_id=91 ; 

select * from transactions;



-- Find total balance of each customer

SELECT c.name, SUM(a.balance) AS total_balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
GROUP BY c.name;

-- Find customers with balance more than 1 lakh

SELECT name
FROM customers
WHERE customer_id IN (
    SELECT customer_id 
    FROM accounts 
    GROUP BY customer_id
    HAVING SUM(balance) > 100000
);

-- Monthly Transaction Report

SELECT MONTH(transaction_date) AS month,
SUM(amount) AS total_amount
FROM transactions
GROUP BY MONTH(transaction_date);

-- Find top 5 highest transactions

SELECT *
FROM transactions
ORDER BY amount DESC
LIMIT 5;


-- Detect inactive accounts (No transactions)

SELECT account_id
FROM accounts
WHERE account_id NOT IN (
SELECT DISTINCT account_id FROM transactions
);