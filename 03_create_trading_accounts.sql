USE TradingDB;
GO

CREATE TABLE TradingAccounts (
    account_id   INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT NOT NULL,
     account_type VARCHAR(20) CHECK (account_type IN ('EQUITY','DERIVATIVES')),
     status       VARCHAR(10) DEFAULT 'ACTIVE'
                  CHECK (status IN ('ACTIVE','BLOCKED','CLOSED')),
     open_date    DATE DEFAULT GETDATE(),
     CONSTRAINT fk_acc_cust FOREIGN KEY (customer_id)
         REFERENCES Customers(customer_id)
);
