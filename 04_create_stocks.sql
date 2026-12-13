USE TradingDB;
GO

CREATE TABLE Stocks (
    stock_id     INT IDENTITY(1,1) PRIMARY KEY,
    symbol       VARCHAR(20) NOT NULL UNIQUE,
    company_name VARCHAR(100) NOT NULL,
    exchange     VARCHAR(10) CHECK (exchange IN ('NSE','BSE')),
    last_price   DECIMAL(10,2)
);
