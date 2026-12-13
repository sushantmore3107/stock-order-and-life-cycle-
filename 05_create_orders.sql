USE TradingDB;
GO

CREATE TABLE Orders (
    order_id          INT IDENTITY(1001,1) PRIMARY KEY,
    account_id        INT NOT NULL,
    stock_id          INT NOT NULL,
    order_type        VARCHAR(4) NOT NULL CHECK (order_type IN ('BUY','SELL')),
    order_category    VARCHAR(6) NOT NULL CHECK (order_category IN ('MARKET','LIMIT')),
    quantity          INT NOT NULL CHECK (quantity > 0),
    price             DECIMAL(10,2),
    order_status      VARCHAR(10) NOT NULL
        CHECK (order_status IN ('PENDING','COMPLETED','REJECTED','CANCELLED')),
    rejection_reason VARCHAR(100) NULL,
    order_datetime    DATETIME DEFAULT GETDATE(),
    CONSTRAINT fk_ord_acc    FOREIGN KEY (account_id)
        REFERENCES TradingAccounts(account_id),
    CONSTRAINT fk_ord_stock FOREIGN KEY (stock_id)
        REFERENCES Stocks(stock_id)
);
