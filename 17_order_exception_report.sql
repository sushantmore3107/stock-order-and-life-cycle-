USE TradingDB;
GO

SELECT o.order_id, c.full_name, s.symbol, o.order_status,
       ISNULL(o.rejection_reason,'N/A') AS reason, o.order_datetime
FROM Orders o
JOIN TradingAccounts a ON o.account_id = a.account_id
JOIN Customers c       ON a.customer_id = c.customer_id
JOIN Stocks s          ON o.stock_id    = s.stock_id
WHERE o.order_status IN ('REJECTED','CANCELLED')
   OR (o.order_status = 'PENDING'
       AND o.order_datetime < DATEADD(HOUR,-1,GETDATE()));
