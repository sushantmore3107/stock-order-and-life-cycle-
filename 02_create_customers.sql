USE TradingDB;
GO

CREATE TABLE Customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name    VARCHAR(100) NOT NULL,
    email        VARCHAR(100) UNIQUE,
    phone        VARCHAR(15),
    city         VARCHAR(50),
    created_date DATE DEFAULT GETDATE()
);
