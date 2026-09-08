CREATE DATABASE OnlineBankingSystem;
USE OnlineBankingSystem;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    AccountType ENUM('Savings', 'Current') DEFAULT 'Savings',
    Balance DECIMAL(15, 2) DEFAULT 0.00,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    AccountID INT,
    Amount DECIMAL(15, 2) NOT NULL,
    TransactionType ENUM('Deposit', 'Withdrawal') NOT NULL,
    TransactionDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);

ALTER TABLE Accounts 
ADD CONSTRAINT chk_balance_non_negative CHECK (Balance >= 0);

ALTER TABLE Transactions 
ADD CONSTRAINT chk_amount_positive CHECK (Amount > 0);

INSERT INTO Customers (FullName, Email) VALUES ('Ajay Kumar', 'ajay3201@gmail.com');
INSERT INTO Accounts (CustomerID, AccountType, Balance) VALUES (1, 'Savings', 1000.00);
INSERT INTO Transactions (AccountID, Amount, TransactionType) VALUES (1, 1000.00, 'Deposit');

SELECT * FROM Accounts;

ALTER TABLE Customers ADD COLUMN Password VARCHAR(100) NOT NULL DEFAULT 'password123';

SELECT * FROM Customers;


DELIMITER //

CREATE PROCEDURE ProcessTransaction(
    IN p_AccountID INT,
    IN p_Amount DECIMAL(15, 2),
    IN p_Type ENUM('Deposit', 'Withdrawal')
)
BEGIN
    -- 1. Insert the transaction record
    INSERT INTO Transactions (AccountID, Amount, TransactionType) 
    VALUES (p_AccountID, p_Amount, p_Type);

    -- 2. Update the balance based on type
    IF p_Type = 'Deposit' THEN
        UPDATE Accounts SET Balance = Balance + p_Amount WHERE AccountID = p_AccountID;
    ELSEIF p_Type = 'Withdrawal' THEN
        UPDATE Accounts SET Balance = Balance - p_Amount WHERE AccountID = p_AccountID;
    END IF;
END //

DELIMITER ;

SELECT 
    t.TransactionDate, 
    t.TransactionType, 
    t.Amount 
FROM Transactions t
JOIN Accounts a ON t.AccountID = a.AccountID
WHERE a.CustomerID = 1  
ORDER BY t.TransactionDate DESC;